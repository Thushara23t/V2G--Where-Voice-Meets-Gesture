// Configuration file for V2G Backend
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

export const config = {
  // Database Configuration
  database: {
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'v2g_database'
  },
  
  // JWT Configuration
  jwt: {
    secret: process.env.JWT_SECRET || 'your-secret-key-here'
  },
  
  // Google Cloud Speech API Configuration
  googleCloud: {
    credentialsPath: path.join(__dirname, 'google-credentials.json'),
    projectId: process.env.GOOGLE_CLOUD_PROJECT_ID || null
  },
  
  // Server Configuration
  server: {
    port: process.env.PORT || 5000,
    nodeEnv: process.env.NODE_ENV || 'development'
  },
  
  // Speech Recognition Settings
  speechAPI: {
    timeout: parseInt(process.env.SPEECH_API_TIMEOUT) || 300000, // 5 minutes
    maxFileSize: parseInt(process.env.MAX_AUDIO_FILE_SIZE) || 52428800, // 50MB
    supportedFormats: ['.mp3', '.wav', '.m4a', '.ogg', '.flac'],
    maxDuration: 300 // 5 minutes in seconds
  }
}; 