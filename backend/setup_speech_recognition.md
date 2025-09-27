# Speech Recognition Setup Guide

This guide will help you set up proper speech recognition for the V2G Interface using the Python SpeechRecognition library.

## Prerequisites

1. **Python**: Make sure Python 3.7+ is installed
2. **pip**: Python package manager
3. **System audio libraries** (varies by OS)

## Installation Steps

### 1. Install Python Dependencies

```bash
# Navigate to the backend directory
cd backend

# Install Python packages
pip install -r requirements.txt
```

### 2. Platform-Specific Setup

#### Windows
```bash
# Install additional system dependencies for audio processing
pip install pipwin
pipwin install pyaudio
```

#### macOS
```bash
# Install system dependencies
brew install portaudio ffmpeg
pip install pyaudio
```

#### Linux (Ubuntu/Debian)
```bash
# Install system dependencies
sudo apt update
sudo apt install python3-dev python3-pip
sudo apt install portaudio19-dev ffmpeg
pip install pyaudio
```

### 3. Install Node.js Dependencies

```bash
# In the backend directory
npm install
```

### 4. Test the Setup

```bash
# Start the backend server
npm start

# Test the speech recognition endpoint
curl http://localhost:5000/api/speech-to-text/test
```

## Features

### Supported Audio Formats
- **Input**: MP3, WAV, MP4, M4A, AAC, OGG, WebM, FLAC
- **Processing**: Automatic conversion to WAV for recognition
- **Cleanup**: Temporary files are automatically removed

### Recognition Methods
1. **Google Speech Recognition** (Primary)
   - High accuracy
   - Requires internet connection
   - Free tier with usage limits

2. **Sphinx (PocketSphinx)** (Fallback)
   - Offline recognition
   - Lower accuracy but works without internet
   - Automatically used if Google service fails

### Supported Languages
- English (US, UK)
- Spanish (Spain)
- French (France)
- German (Germany)
- Italian (Italy)
- Portuguese (Brazil)
- Japanese
- Korean
- Chinese (Simplified)

## Troubleshooting

### Common Issues

#### 1. "No module named 'speech_recognition'"
```bash
pip install SpeechRecognition
```

#### 2. "No module named 'pydub'"
```bash
pip install pydub
```

#### 3. PyAudio installation errors
**Windows:**
```bash
pip install pipwin
pipwin install pyaudio
```

**macOS:**
```bash
brew install portaudio
pip install pyaudio
```

**Linux:**
```bash
sudo apt install portaudio19-dev
pip install pyaudio
```

#### 4. FFmpeg not found
**Windows:** Download from https://ffmpeg.org/download.html
**macOS:** `brew install ffmpeg`
**Linux:** `sudo apt install ffmpeg`

#### 5. Python path issues
If you get "python not found", try:
- Change `pythonPath: 'python'` to `pythonPath: 'python3'` in `speech.js`
- Or ensure Python is in your system PATH

### Testing Recognition Quality

1. Use clear, high-quality audio files
2. Minimize background noise
3. Ensure audio is not too long (< 5 minutes recommended)
4. Check the confidence score in the response

### Performance Tips

1. **Audio Quality**: Higher quality audio = better recognition
2. **File Size**: Compress large files before upload
3. **Language**: Specify the correct language code for better accuracy
4. **Duration**: Shorter clips (< 1 minute) process faster

## API Usage

### Upload Audio File
```javascript
const formData = new FormData();
formData.append('audio', audioFile);
formData.append('language', 'en-US'); // optional

fetch('http://localhost:5000/api/speech-to-text', {
  method: 'POST',
  body: formData
})
.then(response => response.json())
.then(data => {
  console.log('Recognition result:', data.recognized_text);
  console.log('Confidence:', data.confidence);
  console.log('Method used:', data.method);
});
```

### Response Format
```json
{
  "success": true,
  "recognized_text": "Hello, how are you today?",
  "confidence": "high",
  "language": "en-US",
  "method": "google_speech_recognition",
  "detected_gestures": [...],
  "audio_file": "example.mp3"
}
```

## Security Notes

- Audio files are temporarily stored and automatically deleted after processing
- No audio data is permanently stored on the server
- Google Speech Recognition may send audio to Google servers (online processing)
- Use Sphinx for offline processing if data privacy is critical 