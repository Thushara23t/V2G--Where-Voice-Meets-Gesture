#!/usr/bin/env python3
"""
Simplified audio processor for testing
This version simulates speech recognition to help debug the upload process
"""

import sys
import json
import os

def simulate_speech_recognition(audio_path, language='en-US'):
    """
    Simulate speech recognition for testing purposes
    """
    try:
        # Check if file exists
        if not os.path.exists(audio_path):
            return {
                'success': False,
                'error': f'Audio file not found: {audio_path}',
                'recognized_text': '',
                'confidence': 'none'
            }
        
        # Get file info
        file_size = os.path.getsize(audio_path)
        file_ext = os.path.splitext(audio_path)[1].lower()
        
        # Simulate processing based on file type
        if file_ext in ['.wav', '.mp3', '.m4a', '.aac']:
            # Simulate successful recognition
            sample_texts = [
                "Hello, this is a test audio file",
                "Testing speech recognition system", 
                "Good morning everyone",
                "Thank you for using our service",
                "This is working correctly"
            ]
            
            # Choose text based on file size (for consistency)
            text_index = file_size % len(sample_texts)
            recognized_text = sample_texts[text_index]
            
            return {
                'success': True,
                'recognized_text': recognized_text,
                'confidence': 'high',
                'language': language,
                'method': 'simulated_recognition',
                'file_info': {
                    'size': file_size,
                    'extension': file_ext
                }
            }
        else:
            return {
                'success': False,
                'error': f'Unsupported file format: {file_ext}',
                'recognized_text': '',
                'confidence': 'none'
            }
            
    except Exception as e:
        return {
            'success': False,
            'error': f'Processing error: {str(e)}',
            'recognized_text': '',
            'confidence': 'none'
        }

def main():
    """Main function to handle command line arguments"""
    if len(sys.argv) < 2:
        print(json.dumps({
            'success': False,
            'error': 'No audio file path provided'
        }))
        sys.exit(1)
    
    audio_path = sys.argv[1]
    language = sys.argv[2] if len(sys.argv) > 2 else 'en-US'
    
    # Process the audio file
    result = simulate_speech_recognition(audio_path, language)
    
    # Output result as JSON
    print(json.dumps(result, ensure_ascii=False))

if __name__ == "__main__":
    main() 