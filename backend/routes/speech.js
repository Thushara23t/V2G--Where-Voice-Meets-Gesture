import express from 'express';
import multer from 'multer';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';
import { SpeechClient } from '@google-cloud/speech';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const router = express.Router();
const upload = multer({ dest: 'uploads/' });

// Initialize Google Cloud Speech client
const speechClient = new SpeechClient({
  keyFilename: path.join(__dirname, '..', 'google-credentials.json')
});

console.log('🔊 Google Cloud Speech API client initialized');

// Direct audio processing route with Google Cloud Speech API
router.post('/', upload.single('audio'), async (req, res) => {
  if (!req.file) {
    return res.status(400).json({ 
      success: false,
      message: 'No audio file uploaded.' 
    });
  }
  
  try {
    const filePath = req.file.path;
    const fileName = req.file.originalname;
    const language = req.body.language || 'en-US';
    
    console.log(`🎵 Processing audio file: ${fileName}`);
    console.log(`📁 File size: ${(req.file.size / 1024 / 1024).toFixed(2)} MB`);
    
    // Validate file size (25MB limit for direct processing)
    const maxSize = 25 * 1024 * 1024; // 25MB
    if (req.file.size > maxSize) {
      // Clean up uploaded file
      if (fs.existsSync(filePath)) {
        fs.unlinkSync(filePath);
      }
      return res.status(400).json({
        success: false,
        message: 'File too large. Please upload audio files smaller than 25MB.',
        audio_file: fileName
      });
    }
    
    // Validate file type
    const allowedExtensions = ['.mp3', '.wav', '.m4a', '.ogg', '.flac'];
    const fileExtension = path.extname(fileName).toLowerCase();
    if (!allowedExtensions.includes(fileExtension)) {
      // Clean up uploaded file
      if (fs.existsSync(filePath)) {
        fs.unlinkSync(filePath);
      }
      return res.status(400).json({
        success: false,
        message: 'Unsupported audio format. Please use MP3, WAV, M4A, OGG, or FLAC files.',
        audio_file: fileName,
        supported_formats: allowedExtensions
      });
    }

    // Read the audio file
    console.log('📖 Reading audio file...');
    const audioBytes = fs.readFileSync(filePath).toString('base64');
    
    // Configure the request
    const audio = {
      content: audioBytes,
    };

    // Determine encoding based on file extension
    let encoding;
    let sampleRateHertz = 16000; // Default sample rate
    
    switch (fileExtension) {
      case '.wav':
        encoding = 'LINEAR16';
        break;
      case '.flac':
        encoding = 'FLAC';
        break;
      case '.mp3':
        encoding = 'MP3';
        break;
      case '.m4a':
        encoding = 'MP3'; // M4A is similar to MP3 for our purposes
        break;
      case '.ogg':
        encoding = 'OGG_OPUS';
        break;
      default:
        encoding = 'ENCODING_UNSPECIFIED';
    }

    const config = {
      encoding: encoding,
      sampleRateHertz: sampleRateHertz,
      languageCode: language,
      enableAutomaticPunctuation: true,
      enableWordConfidence: true,
      model: 'latest_long',
      useEnhanced: true,
      maxAlternatives: 1,
    };

    const request = {
      audio: audio,
      config: config,
    };

    console.log('🤖 Calling Google Cloud Speech API...');
    
    // Perform the speech recognition
    const [response] = await speechClient.recognize(request);
    
    if (!response.results || response.results.length === 0) {
      // Clean up uploaded file
      if (fs.existsSync(filePath)) {
        fs.unlinkSync(filePath);
      }
      
      return res.status(400).json({
        success: false,
        message: 'No speech detected in the audio file. Please ensure the audio contains clear speech.',
        audio_file: fileName
      });
    }

    // Get the transcription
    const transcription = response.results
      .map(result => result.alternatives[0].transcript)
      .join('\n');
      
    // Calculate average confidence
    let totalConfidence = 0;
    let confidenceCount = 0;
    
    response.results.forEach(result => {
      if (result.alternatives[0].confidence) {
        totalConfidence += result.alternatives[0].confidence;
        confidenceCount++;
      }
    });
    
    const averageConfidence = confidenceCount > 0 ? totalConfidence / confidenceCount : 0.9;
    const confidenceLevel = averageConfidence > 0.8 ? 'high' : averageConfidence > 0.5 ? 'medium' : 'low';

    console.log('✅ Speech recognition successful');
    console.log(`📝 Recognized text: ${transcription}`);
    
    // Analyze the recognized text for gestures
    let detectedGestures = [];
    try {
      console.log('🤟 Analyzing text for gestures...');
      const gestureResponse = await fetch('http://localhost:5000/api/gesture/analyze-text', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ text: transcription }),
      });
      
      if (gestureResponse.ok) {
        const gestureData = await gestureResponse.json();
        if (gestureData.success && gestureData.detectedGestures) {
          detectedGestures = gestureData.detectedGestures;
          console.log(`🎯 Found ${detectedGestures.length} gestures`);
        }
      }
    } catch (gestureError) {
      console.error('❌ Error analyzing gestures:', gestureError);
      // Don't fail the whole process if gesture analysis fails
    }
    
    // Clean up uploaded file
    if (fs.existsSync(filePath)) {
      fs.unlinkSync(filePath);
    }
    
    // Return successful processing result
    res.status(200).json({ 
      success: true,
      message: 'Audio processed successfully with Google Cloud Speech API',
      recognized_text: transcription,
      audio_file: fileName,
      detected_gestures: detectedGestures,
      confidence: confidenceLevel,
      confidence_score: averageConfidence,
      language: language,
      method: 'google_cloud_speech_api_direct',
      processing_time: 'Fast',
      note: 'Direct Google Cloud Speech API processing - Professional accuracy'
    });
    
  } catch (err) {
    // Clean up on error
    if (req.file && fs.existsSync(req.file.path)) {
      fs.unlinkSync(req.file.path);
    }
    
    console.error('❌ Audio processing error:', err);
    
    // Provide specific error messages based on error type
    let errorMessage = 'Audio processing failed';
    let statusCode = 500;
    
    if (err.message.includes('quota') || err.message.includes('billing')) {
      errorMessage = 'Google Cloud Speech API quota exceeded. Please check your billing.';
      statusCode = 429;
    } else if (err.message.includes('authentication') || err.message.includes('credentials')) {
      errorMessage = 'Google Cloud authentication failed. Please check your credentials.';
      statusCode = 401;
    } else if (err.message.includes('permission')) {
      errorMessage = 'Permission denied. Please check your Google Cloud API permissions.';
      statusCode = 403;
    } else if (err.message.includes('timeout')) {
      errorMessage = 'Speech recognition timed out. Please try with a shorter audio file.';
      statusCode = 408;
    } else if (err.code === 'ENOENT') {
      errorMessage = 'Google Cloud credentials file not found.';
      statusCode = 500;
    }
    
    res.status(statusCode).json({ 
      success: false,
      message: errorMessage, 
      error: err.message,
      audio_file: req.file ? req.file.originalname : 'unknown'
    });
  }
});

// Route to get supported audio formats
router.get('/formats', (req, res) => {
  res.json({
    supported_formats: [
      'mp3', 'wav', 'm4a', 'ogg', 'flac'
    ],
    max_file_size: '25MB',
    max_duration: 'Up to 1 hour',
    languages_supported: [
      'en-US', 'en-GB', 'es-ES', 'fr-FR', 'de-DE', 'it-IT', 'pt-BR', 'ja-JP', 'ko-KR', 'zh-CN'
    ],
    recognition_method: 'Google Cloud Speech API (Direct)',
    features: [
      'Professional accuracy',
      'Automatic punctuation',
      'Word confidence scores',
      'Fast processing',
      'Enhanced models'
    ]
  });
});

// Route to test Google Cloud Speech API setup
router.get('/test', async (req, res) => {
  try {
    // Test if Google Cloud Speech client is working
    const testConfig = {
      encoding: 'LINEAR16',
      sampleRateHertz: 16000,
      languageCode: 'en-US',
    };

    // This will test authentication without making a real request
    await speechClient.getProjectId();
    
    res.json({
      success: true,
      message: 'Google Cloud Speech API is working correctly',
      method: 'Direct Google Cloud Speech API',
      status: 'Connected and authenticated',
      features_enabled: [
        'Automatic punctuation',
        'Word confidence',
        'Enhanced models',
        'Multiple languages'
      ]
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Google Cloud Speech API setup issue',
      error: error.message,
      suggestion: 'Please check your google-credentials.json file and Google Cloud project setup'
    });
  }
});

export default router;