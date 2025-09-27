#!/usr/bin/env python3
"""
Speech Recognition Script for V2G Interface
Uses Google Cloud Speech API for professional speech recognition
"""

import sys
import json
import os
import tempfile
from pathlib import Path

try:
    from google.cloud import speech
    from google.oauth2 import service_account
    import google.auth
except ImportError:
    print(json.dumps({
        'success': False,
        'error': 'Google Cloud Speech library not installed. Run: pip install google-cloud-speech'
    }))
    sys.exit(1)

try:
    from pydub import AudioSegment
    import warnings
    # Suppress pydub warnings about ffmpeg
    warnings.filterwarnings("ignore", category=RuntimeWarning)
    HAS_PYDUB = True
except ImportError:
    HAS_PYDUB = False

def setup_google_credentials():
    """Setup Google Cloud credentials"""
    try:
        # Check for credentials file in the same directory as this script
        script_dir = os.path.dirname(os.path.abspath(__file__))
        credentials_path = os.path.join(script_dir, 'google-credentials.json')
        
        print(f"Looking for credentials at: {credentials_path}", file=sys.stderr)
        
        if os.path.exists(credentials_path):
            os.environ['GOOGLE_APPLICATION_CREDENTIALS'] = credentials_path
            print(f"✅ Using credentials from: {credentials_path}", file=sys.stderr)
            
            # Verify the credentials file is valid JSON
            try:
                with open(credentials_path, 'r') as f:
                    import json
                    creds_data = json.load(f)
                    if 'type' in creds_data and 'project_id' in creds_data:
                        print(f"✅ Valid service account credentials for project: {creds_data.get('project_id', 'unknown')}", file=sys.stderr)
                        return True
                    else:
                        print("❌ Invalid credentials file format", file=sys.stderr)
                        return False
            except json.JSONDecodeError:
                print("❌ Credentials file is not valid JSON", file=sys.stderr)
                return False
            except Exception as e:
                print(f"❌ Error reading credentials file: {str(e)}", file=sys.stderr)
                return False
        else:
            print(f"❌ Credentials file not found at: {credentials_path}", file=sys.stderr)
            # Try to use default credentials
            try:
                credentials, project = google.auth.default()
                print("✅ Using default Google Cloud credentials", file=sys.stderr)
                return True
            except Exception as e:
                print(f"❌ No Google Cloud credentials found: {str(e)}", file=sys.stderr)
                return False
    except Exception as e:
        print(f"❌ Error setting up credentials: {str(e)}", file=sys.stderr)
        return False

def convert_audio_to_wav(audio_path, max_duration=300):
    """Convert audio file to WAV format for Google Cloud Speech API with duration limit"""
    try:
        # Get file extension
        file_ext = os.path.splitext(audio_path)[1].lower()
        
        if file_ext == '.wav':
            # Check if WAV file is too long
            if HAS_PYDUB:
                try:
                    audio = AudioSegment.from_wav(audio_path)
                    duration_seconds = len(audio) / 1000
                    if duration_seconds > max_duration:
                        return truncate_audio(audio_path, max_duration)
                except:
                    pass  # If we can't check duration, proceed anyway
            return audio_path
        
        # If we don't have pydub, only accept WAV files
        if not HAS_PYDUB:
            raise Exception("Only WAV files are supported. Please install pydub for MP3 support: pip install pydub")
        
        # Convert using pydub with duration check
        try:
            with warnings.catch_warnings():
                warnings.simplefilter("ignore")
                
                if file_ext == '.mp3':
                    audio = AudioSegment.from_file(audio_path, format="mp3")
                elif file_ext == '.m4a':
                    audio = AudioSegment.from_file(audio_path, format="m4a")
                elif file_ext == '.ogg':
                    audio = AudioSegment.from_file(audio_path, format="ogg")
                elif file_ext == '.flac':
                    audio = AudioSegment.from_file(audio_path, format="flac")
                else:
                    # For other formats
                    audio = AudioSegment.from_file(audio_path)
                
                # Check duration and truncate if necessary
                duration_seconds = len(audio) / 1000
                if duration_seconds > max_duration:
                    print(f"Audio duration ({duration_seconds:.1f}s) exceeds limit ({max_duration}s). Truncating...", file=sys.stderr)
                    audio = audio[:max_duration * 1000]  # Truncate to max_duration seconds
                
                # Convert to mono 16kHz WAV for best Cloud Speech API results
                audio = audio.set_frame_rate(16000).set_channels(1)
                
                # Create a temporary WAV file
                wav_path = audio_path.rsplit('.', 1)[0] + '_converted.wav'
                audio.export(wav_path, format="wav")
                return wav_path
                
        except Exception as e:
            # If conversion fails, try to use original file for supported formats
            if file_ext in ['.wav', '.flac']:
                return audio_path
            else:
                raise Exception(f"Could not convert {file_ext} file. Error: {str(e)}. Supported formats: WAV, MP3, M4A, OGG, FLAC")
                
    except Exception as e:
        raise Exception(f"Audio conversion failed: {str(e)}")

def truncate_audio(audio_path, max_duration):
    """Truncate audio file to maximum duration"""
    try:
        if not HAS_PYDUB:
            return audio_path
            
        audio = AudioSegment.from_file(audio_path)
        truncated = audio[:max_duration * 1000]  # Convert to milliseconds
        
        # Convert to mono 16kHz for best results
        truncated = truncated.set_frame_rate(16000).set_channels(1)
        
        wav_path = audio_path.rsplit('.', 1)[0] + '_truncated.wav'
        truncated.export(wav_path, format="wav")
        return wav_path
    except:
        return audio_path

def recognize_speech_with_google_cloud(audio_path, language='en-US'):
    """
    Recognize speech from an audio file using Google Cloud Speech API
    
    Args:
        audio_path (str): Path to the audio file
        language (str): Language code for recognition (default: en-US)
    
    Returns:
        dict: Recognition result with text and confidence
    """
    converted_audio_path = None
    
    try:
        # Check if file exists and is readable
        if not os.path.exists(audio_path):
            return {
                'success': False,
                'error': 'Audio file not found',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Check file size (limit to 50MB)
        file_size = os.path.getsize(audio_path)
        if file_size > 50 * 1024 * 1024:  # 50MB limit
            return {
                'success': False,
                'error': 'Audio file too large. Please use files smaller than 50MB.',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Setup Google Cloud credentials
        if not setup_google_credentials():
            return {
                'success': False,
                'error': 'Google Cloud credentials not found. Please ensure google-credentials.json is in the backend folder.',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Convert audio to WAV if needed (with 5-minute limit)
        try:
            wav_path = convert_audio_to_wav(audio_path, max_duration=300)
            converted_audio_path = wav_path if wav_path != audio_path else None
            print("Audio conversion completed", file=sys.stderr)
        except Exception as conv_error:
            return {
                'success': False,
                'error': f'Audio format not supported or file corrupted: {str(conv_error)}',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Initialize Google Cloud Speech client
        try:
            client = speech.SpeechClient()
            print("Google Cloud Speech client initialized", file=sys.stderr)
        except Exception as client_error:
            return {
                'success': False,
                'error': f'Failed to initialize Google Cloud Speech client: {str(client_error)}',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Load audio file
        try:
            print("Loading audio file...", file=sys.stderr)
            with open(wav_path, 'rb') as audio_file:
                content = audio_file.read()
            print("Audio file loaded successfully", file=sys.stderr)
        except Exception as file_error:
            return {
                'success': False,
                'error': f'Could not read audio file: {str(file_error)}',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Configure recognition settings
        audio = speech.RecognitionAudio(content=content)
        config = speech.RecognitionConfig(
            encoding=speech.RecognitionConfig.AudioEncoding.LINEAR16,
            sample_rate_hertz=16000,
            language_code=language,
            enable_automatic_punctuation=True,
            enable_word_confidence=True,
            model='latest_long',  # Use latest model for best accuracy
            use_enhanced=True  # Use enhanced model if available
        )
        
        # Perform speech recognition with retry mechanism
        max_retries = 3
        for attempt in range(max_retries):
            try:
                print(f"Attempting speech recognition (attempt {attempt + 1}/{max_retries})...", file=sys.stderr)
                
                # Use long running operation for files longer than 1 minute
                if len(content) > 10 * 1024 * 1024:  # 10MB threshold for long running
                    print("Using long running operation for large file...", file=sys.stderr)
                    operation = client.long_running_recognize(config=config, audio=audio)
                    response = operation.result(timeout=300)  # 5 minutes timeout
                else:
                    print("Using synchronous recognition...", file=sys.stderr)
                    response = client.recognize(config=config, audio=audio)
                
                # Process results
                if not response.results:
                    return {
                        'success': False,
                        'error': 'No speech detected in the audio file. Please ensure the audio contains clear speech.',
                        'recognized_text': '',
                        'confidence': 'none'
                    }
                
                # Get the best result
                result = response.results[0]
                alternative = result.alternatives[0]
                
                # Calculate average confidence
                confidence_score = alternative.confidence if hasattr(alternative, 'confidence') else 0.8
                confidence_level = 'high' if confidence_score > 0.8 else 'medium' if confidence_score > 0.5 else 'low'
                
                print("Speech recognition successful", file=sys.stderr)
                return {
                    'success': True,
                    'recognized_text': alternative.transcript,
                    'confidence': confidence_level,
                    'confidence_score': confidence_score,
                    'language': language,
                    'method': 'google_cloud_speech_api',
                    'attempts': attempt + 1
                }
                
            except Exception as e:
                error_msg = str(e)
                print(f"Attempt {attempt + 1} failed: {error_msg}", file=sys.stderr)
                
                if attempt == max_retries - 1:  # Last attempt
                    if 'quota' in error_msg.lower() or 'billing' in error_msg.lower():
                        return {
                            'success': False,
                            'error': 'Google Cloud Speech API quota exceeded or billing issue. Please check your Google Cloud console.',
                            'recognized_text': '',
                            'confidence': 'none'
                        }
                    elif 'credentials' in error_msg.lower() or 'authentication' in error_msg.lower():
                        return {
                            'success': False,
                            'error': 'Google Cloud authentication failed. Please check your credentials file.',
                            'recognized_text': '',
                            'confidence': 'none'
                        }
                    elif 'timeout' in error_msg.lower():
                        return {
                            'success': False,
                            'error': 'Speech recognition timed out. Please try with a shorter audio file.',
                            'recognized_text': '',
                            'confidence': 'none'
                        }
                    else:
                        return {
                            'success': False,
                            'error': f'Google Cloud Speech API error: {error_msg}',
                            'recognized_text': '',
                            'confidence': 'none'
                        }
                
                # Wait before retry
                import time
                time.sleep(2 + attempt)  # Progressive backoff
    
    except Exception as e:
        return {
            'success': False,
            'error': f'Audio processing error: {str(e)}',
            'recognized_text': '',
            'confidence': 'none'
        }
    
    finally:
        # Clean up converted file
        if converted_audio_path and os.path.exists(converted_audio_path):
            try:
                os.remove(converted_audio_path)
            except:
                pass

def main():
    """Main function to handle command line arguments"""
    try:
        if len(sys.argv) < 2:
            print(json.dumps({
                'success': False,
                'error': 'No audio file path provided'
            }))
            sys.exit(1)
        
        audio_path = sys.argv[1]
        language = sys.argv[2] if len(sys.argv) > 2 else 'en-US'
        
        # Check if file exists
        if not os.path.exists(audio_path):
            print(json.dumps({
                'success': False,
                'error': f'Audio file not found: {audio_path}'
            }))
            sys.exit(1)
        
        # Check file size (limit to 50MB)
        file_size = os.path.getsize(audio_path)
        if file_size > 50 * 1024 * 1024:  # 50MB
            print(json.dumps({
                'success': False,
                'error': 'Audio file too large. Maximum size is 50MB.'
            }))
            sys.exit(1)
        
        # Process the audio file
        result = recognize_speech_with_google_cloud(audio_path, language)
        
        # Output result as JSON
        print(json.dumps(result, ensure_ascii=False))
        
    except KeyboardInterrupt:
        print(json.dumps({
            'success': False,
            'error': 'Processing interrupted by user'
        }))
        sys.exit(1)
    except Exception as e:
        print(json.dumps({
            'success': False,
            'error': f'Unexpected error: {str(e)}'
        }))
        sys.exit(1)

if __name__ == "__main__":
    main() 