import express from 'express';
import pool from '../db.js';

const router = express.Router();

// Store recognized text/audio with gestures
router.post('/', async (req, res) => {
  const { user_id, recognized_text, audio_file, input_type, detected_gestures } = req.body;
  
  if (!user_id || !recognized_text || !input_type) {
    return res.status(400).json({ message: 'Missing required fields' });
  }

  const connection = await pool.getConnection();
  
  try {
    await connection.beginTransaction();
    
    // Insert the main history record
    const [historyResult] = await connection.query(
      'INSERT INTO user_history (user_id, recognized_text, audio_file, input_type) VALUES (?, ?, ?, ?)', 
      [user_id, recognized_text, audio_file || null, input_type]
    );
    
    const historyId = historyResult.insertId;
    
    // If gestures are detected, store them in gesture_history table
    if (detected_gestures && Array.isArray(detected_gestures) && detected_gestures.length > 0) {
      const gestureInserts = detected_gestures.map(gesture => [
        user_id,
        historyId,
        gesture.word,
        gesture.type,
        gesture.images && gesture.images.length > 0 ? 
          `${gesture.type}/${gesture.word}/${gesture.images[0]}` : null,
        gesture.position || 0
      ]);
      
      await connection.query(
        'INSERT INTO gesture_history (user_id, history_id, gesture_word, gesture_type, image_path, position_in_text) VALUES ?',
        [gestureInserts]
      );
    }
    
    await connection.commit();
    
    res.status(201).json({ 
      message: 'History saved successfully',
      history_id: historyId,
      gestures_stored: detected_gestures ? detected_gestures.length : 0
    });
    
  } catch (err) {
    await connection.rollback();
    console.error('Error saving history:', err);
    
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
  } finally {
    connection.release();
  }
});

// Get history for a user with gestures
router.get('/:user_id', async (req, res) => {
  const { user_id } = req.params;
  
  try {
    // Get history records
    const [historyRows] = await pool.query(
      'SELECT * FROM user_history WHERE user_id = ? ORDER BY created_at DESC', 
      [user_id]
    );
    
    // Get gestures for each history record
    const historyWithGestures = await Promise.all(
      historyRows.map(async (history) => {
        const [gestureRows] = await pool.query(
          'SELECT * FROM gesture_history WHERE history_id = ? ORDER BY position_in_text ASC',
          [history.id]
        );
        
        return {
          ...history,
          detected_gestures: gestureRows
        };
      })
    );
    
    res.json(historyWithGestures);
    
  } catch (err) {
    console.error('Error fetching history:', err);
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Get gesture statistics for a user
router.get('/:user_id/gesture-stats', async (req, res) => {
  const { user_id } = req.params;
  
  try {
    const [stats] = await pool.query(`
      SELECT 
        COUNT(*) as total_gestures,
        COUNT(CASE WHEN gesture_type = 'pose' THEN 1 END) as pose_gestures,
        COUNT(CASE WHEN gesture_type = 'alphanumeric' THEN 1 END) as alphanumeric_gestures,
        COUNT(DISTINCT gesture_word) as unique_gestures
      FROM gesture_history 
      WHERE user_id = ?
    `, [user_id]);
    
    res.json(stats[0] || {
      total_gestures: 0,
      pose_gestures: 0,
      alphanumeric_gestures: 0,
      unique_gestures: 0
    });
    
  } catch (err) {
    console.error('Error fetching gesture stats:', err);
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Delete a history record (and associated gestures)
router.delete('/:history_id', async (req, res) => {
  const { history_id } = req.params;
  const { user_id } = req.body;
  
  if (!user_id) {
    return res.status(400).json({ message: 'User ID required' });
  }
  
  const connection = await pool.getConnection();
  
  try {
    await connection.beginTransaction();
    
    // Delete gestures first (foreign key constraint)
    await connection.query(
      'DELETE FROM gesture_history WHERE history_id = ? AND user_id = ?',
      [history_id, user_id]
    );
    
    // Delete history record
    const [result] = await connection.query(
      'DELETE FROM user_history WHERE id = ? AND user_id = ?',
      [history_id, user_id]
    );
    
    await connection.commit();
    
    if (result.affectedRows === 0) {
      return res.status(404).json({ message: 'History record not found' });
    }
    
    res.json({ message: 'History record deleted successfully' });
    
  } catch (err) {
    await connection.rollback();
    console.error('Error deleting history:', err);
    res.status(500).json({ message: 'Server error', error: err.message });
  } finally {
    connection.release();
  }
});

export default router;
