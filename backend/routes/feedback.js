import express from 'express';
import pool from '../db.js';
import Sentiment from 'sentiment';

const router = express.Router();
const sentiment = new Sentiment();

// Submit feedback
router.post('/', async (req, res) => {
  const { user_id, message } = req.body;
  if (!user_id || !message) return res.status(400).json({ message: 'All fields required' });
  
  try {
    // Analyze sentiment
    const result = sentiment.analyze(message);
    const sentimentScore = result.score;
    const sentimentType = sentimentScore > 0 ? 'positive' : sentimentScore < 0 ? 'negative' : 'neutral';
    
    // Store feedback with sentiment analysis
    await pool.query(
      'INSERT INTO feedback (user_id, message, sentiment_type, sentiment_score) VALUES (?, ?, ?, ?)', 
      [user_id, message, sentimentType, sentimentScore]
    );
    
    res.status(201).json({ 
      message: 'Feedback submitted',
      sentiment: {
        type: sentimentType,
        score: sentimentScore,
        comparative: result.comparative
      }
    });
  } catch (err) {
    console.error('Error saving feedback:', err);
    
    // Provide helpful error messages based on the error type
    if (err.code === 'ECONNREFUSED') {
      res.status(503).json({ 
        message: 'Database service unavailable. Please ensure MySQL is running.',
        error: 'Database connection failed',
        suggestion: 'Run: net start mysql (Windows) or sudo systemctl start mysql (Linux)'
      });
    } else if (err.code === 'ER_NO_SUCH_TABLE') {
      res.status(500).json({ 
        message: 'Database tables not found. Please initialize the database.',
        error: 'Missing database tables',
        suggestion: 'Run: npm run init-db'
      });
    } else {
      res.status(500).json({ message: 'Server error', error: err.message });
    }
  }
});

// Get all feedback (admin)
router.get('/', async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT f.*, u.name, u.email FROM feedback f LEFT JOIN users u ON f.user_id = u.id ORDER BY f.created_at DESC'
    );
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Get feedback statistics (admin)
router.get('/stats', async (req, res) => {
  try {
    const [stats] = await pool.query(`
      SELECT 
        sentiment_type,
        COUNT(*) as count,
        AVG(sentiment_score) as avg_score
      FROM feedback 
      WHERE sentiment_type IS NOT NULL
      GROUP BY sentiment_type
    `);
    
    const [total] = await pool.query('SELECT COUNT(*) as total FROM feedback');
    
    res.json({
      sentimentStats: stats,
      totalFeedback: total[0].total
    });
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

export default router;
