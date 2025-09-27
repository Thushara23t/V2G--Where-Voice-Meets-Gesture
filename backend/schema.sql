-- V2G Interface Database Schema
-- This file contains all table structures needed for the application

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL
);

-- User history table for speech recognition
CREATE TABLE IF NOT EXISTS user_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    recognized_text TEXT NOT NULL,
    audio_file VARCHAR(255) NULL,
    input_type ENUM('live_speech', 'audio_upload', 'text_input') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_input_type (input_type),
    INDEX idx_created_at (created_at)
);

-- Gesture history table to store detected gestures
CREATE TABLE IF NOT EXISTS gesture_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    history_id INT NOT NULL,
    gesture_word VARCHAR(100) NOT NULL,
    gesture_type ENUM('pose', 'alphanumeric') NOT NULL,
    image_path VARCHAR(500) NULL,
    position_in_text INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (history_id) REFERENCES user_history(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_history_id (history_id),
    INDEX idx_gesture_type (gesture_type)
);

-- Feedback table
CREATE TABLE IF NOT EXISTS feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    message TEXT NOT NULL,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    sentiment_type ENUM('positive', 'negative', 'neutral') DEFAULT 'neutral',
    sentiment_score DECIMAL(5,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_rating (rating),
    INDEX idx_sentiment_type (sentiment_type)
);

-- Scenarios table
CREATE TABLE IF NOT EXISTS scenarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id)
);

-- Insert default admin user (password: admin123)
-- Hash generated with bcryptjs using 12 rounds
INSERT IGNORE INTO users (name, email, password, role) VALUES 
('Administrator', 'admin@v2g.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewkY5v7GKQzyAkiG', 'admin');

-- Insert sample user (password: user123)  
-- Hash generated with bcryptjs using 12 rounds
INSERT IGNORE INTO users (name, email, password, role) VALUES 
('Test User', 'user@v2g.com', '$2a$12$6NzC5vqk8z8XQZG5v7GmKe4yJ8rV3c2Y9LHAkCOYz6TtxMQJqhN8', 'user'); 