import express from 'express';
import pool from '../db.js';

const router = express.Router();

// Create scenario
router.post('/', async (req, res) => {
  const { user_id, title, description } = req.body;
  if (!user_id || !title) return res.status(400).json({ message: 'User and title required' });
  try {
    await pool.query('INSERT INTO scenarios (user_id, title, description) VALUES (?, ?, ?)', [user_id, title, description]);
    res.status(201).json({ message: 'Scenario created' });
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Get all scenarios (admin)
router.get('/', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT s.*, u.name, u.email FROM scenarios s LEFT JOIN users u ON s.user_id = u.id ORDER BY s.created_at DESC');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

export default router;
