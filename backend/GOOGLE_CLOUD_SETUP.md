# Google Cloud Speech API Setup Guide

## Prerequisites
Your system is now configured to use Google Cloud Speech API for professional audio processing.

## Required Files
You need to place your `google-credentials.json` file in the `backend/` directory.

### Steps to Complete Setup:

1. **Move your credentials file**:
   ```
   Copy your google-credentials.json file to:
   C:\Users\SRISHA\4CB21AI047\project\V2G_interface (2)\backend\google-credentials.json
   ```

2. **Verify the file placement**:
   The file should be located at:
   ```
   backend/
   ├── google-credentials.json  ← Your credentials file here
   ├── audio_processor.py
   ├── routes/
   └── ...
   ```

## What's Changed

### ✅ **New Features with Google Cloud Speech API**:
- **Higher Accuracy**: Professional-grade speech recognition
- **Better Language Support**: Improved support for multiple languages
- **Enhanced Models**: Uses latest speech recognition models
- **Word Confidence**: Provides confidence scores for recognized words
- **Automatic Punctuation**: Adds punctuation automatically
- **Large File Support**: Handles longer audio files efficiently

### 🔧 **Technical Improvements**:
- **Long Running Operations**: For files over 10MB
- **Retry Mechanism**: 3 attempts with progressive backoff
- **Better Error Handling**: Specific error messages for different scenarios
- **Optimal Audio Processing**: Converts to 16kHz mono for best results

## Testing the Setup

After placing your credentials file, test the audio upload functionality:

1. Start the backend server:
   ```bash
   npm start
   ```

2. Upload an audio file through the frontend
3. Check the console for detailed processing logs

## Expected Behavior

- ✅ More accurate speech recognition
- ✅ Better handling of background noise
- ✅ Support for longer audio files
- ✅ Professional-grade results
- ✅ Detailed confidence scores

## Troubleshooting

If you encounter issues:

1. **Credentials Error**: Ensure `google-credentials.json` is in the `backend/` folder
2. **Billing Error**: Check your Google Cloud Console for billing status
3. **Quota Error**: Verify your API quotas in Google Cloud Console
4. **Network Error**: Ensure stable internet connection

## File Limits

- **File Size**: Up to 50MB
- **Duration**: Up to 5 minutes (auto-truncated if longer)
- **Formats**: MP3, WAV, M4A, OGG, FLAC

The system will automatically handle conversion and optimization for best results. 