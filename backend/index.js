import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

dotenv.config();

// Set Google Cloud credentials environment variable
process.env.GOOGLE_APPLICATION_CREDENTIALS = path.join(__dirname, 'google-credentials.json');
console.log(`🔑 Google Cloud credentials: ${process.env.GOOGLE_APPLICATION_CREDENTIALS}`);

import authRoutes from './routes/auth.js';
import feedbackRoutes from './routes/feedback.js';
import scenarioRoutes from './routes/scenario.js';
import speechRoutes from './routes/speech.js';
import historyRoutes from './routes/history.js';
import gestureRoutes from './routes/gesture.js';

const app = express();
app.use(cors());
app.use(express.json());

// Serve static files from dataset
app.use('/dataset', express.static('dataset'));

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({
    status: 'OK',
    message: 'V2G Backend Server is running',
    timestamp: new Date().toISOString(),
    port: PORT,
    routes: {
      auth: '/api/auth',
      feedback: '/api/feedback', 
      scenario: '/api/scenario',
      speech: '/api/speech-to-text',
      history: '/api/history',
      gesture: '/api/gesture'
    }
  });
});

app.use('/api/auth', authRoutes);
app.use('/api/feedback', feedbackRoutes);
app.use('/api/scenario', scenarioRoutes);
app.use('/api/speech-to-text', speechRoutes);
app.use('/api/history', historyRoutes);
app.use('/api/gesture', gestureRoutes);

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`🚀 Backend server running on port ${PORT}`);
  console.log(`🎤 Using Direct Google Cloud Speech API`);
  console.log(`⚡ Fast processing without Python dependencies`);
});
