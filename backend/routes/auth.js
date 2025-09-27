import express from 'express';
import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import pool from '../db.js';

const router = express.Router();

// Get JWT secret with fallback
const getJWTSecret = () => {
  return process.env.JWT_SECRET || 'your-super-secret-jwt-key-for-v2g-interface-2024';
};

// Register
router.post('/register', async (req, res) => {
  const { name, email, password } = req.body;
  
  if (!name || !email || !password) {
    return res.status(400).json({ message: 'All fields required' });
  }
  
  try {
    // Check if user already exists
    const [userExists] = await pool.query('SELECT * FROM users WHERE email = ?', [email]);
    if (userExists.length > 0) {
      return res.status(409).json({ message: 'Email already registered' });
    }
    
    // Hash password and create user
    const hashedPassword = await bcrypt.hash(password, 12);
    const [result] = await pool.query(
      'INSERT INTO users (name, email, password) VALUES (?, ?, ?)', 
      [name, email, hashedPassword]
    );
    
    console.log('✅ User registered successfully:', email);
    res.status(201).json({ 
      message: 'User registered successfully',
      userId: result.insertId 
    });
    
  } catch (err) {
    console.error('❌ Registration error:', err);
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Login
router.post('/login', async (req, res) => {
  const { email, password } = req.body;
  
  if (!email || !password) {
    return res.status(400).json({ message: 'All fields required' });
  }
  
  try {
    console.log('🔍 Login attempt for:', email);
    
    // Find user by email
    const [users] = await pool.query('SELECT * FROM users WHERE email = ? AND status = "active"', [email]);
    
    if (users.length === 0) {
      console.log('❌ User not found:', email);
      return res.status(401).json({ message: 'Invalid credentials' });
    }
    
    const user = users[0];
    console.log('👤 User found:', user.email, 'Role:', user.role);
    
    // Compare password
    const isMatch = await bcrypt.compare(password, user.password);
    
    if (!isMatch) {
      console.log('❌ Password mismatch for:', email);
      return res.status(401).json({ message: 'Invalid credentials' });
    }
    
    // Update last login
    await pool.query('UPDATE users SET last_login = NOW() WHERE id = ?', [user.id]);
    
    // Generate JWT token
    const token = jwt.sign(
      { 
        id: user.id, 
        email: user.email, 
        role: user.role 
      }, 
      getJWTSecret(), 
      { expiresIn: '7d' }
    );
    
    console.log('✅ Login successful for:', email, 'Role:', user.role);
    
    res.json({ 
      message: 'Login successful', 
      token, 
      user: { 
        id: user.id, 
        name: user.name, 
        email: user.email, 
        role: user.role 
      } 
    });
    
  } catch (err) {
    console.error('❌ Login error:', err);
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Get all users (for admin dashboard)
router.get('/users', async (req, res) => {
  try {
    const [users] = await pool.query(
      'SELECT id, name, email, role, status, created_at, last_login FROM users ORDER BY created_at DESC'
    );
    res.json(users);
  } catch (err) {
    console.error('❌ Error fetching users:', err);
    res.status(500).json({ message: 'Server error', error: err.message });
  }
});

// Test database connection
router.get('/test-db', async (req, res) => {
  try {
    const [result] = await pool.query('SELECT COUNT(*) as user_count FROM users');
    const [dbName] = await pool.query('SELECT DATABASE() as db_name');
    
    res.json({
      success: true,
      database: dbName[0].db_name,
      user_count: result[0].user_count,
      message: 'Database connection successful'
    });
  } catch (err) {
    console.error('❌ Database test failed:', err);
    res.status(500).json({ 
      success: false,
      message: 'Database connection failed', 
      error: err.message 
    });
  }
});

export default router;
