-- Migration to add sentiment analysis columns to feedback table
ALTER TABLE feedback 
ADD COLUMN sentiment_type ENUM('positive', 'negative', 'neutral') DEFAULT NULL,
ADD COLUMN sentiment_score DECIMAL(10,2) DEFAULT NULL;

-- Update existing feedback records to neutral if no sentiment is set
UPDATE feedback SET sentiment_type = 'neutral', sentiment_score = 0 WHERE sentiment_type IS NULL; 