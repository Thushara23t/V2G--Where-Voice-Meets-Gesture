# Database Setup Guide for V2G Interface

This guide explains how to set up and initialize the database for the V2G (Voice to Gesture) Interface application.

## Prerequisites

- MySQL Server 8.0+ or MariaDB 10.3+
- Node.js 16+ with npm
- Environment variables configured (see below)

## Environment Configuration

Create a `.env` file in the backend directory with the following variables:

```env
# Database Configuration
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=v2g_interface
DB_PORT=3306

# Server Configuration
PORT=5000

# JWT Configuration (for authentication)
JWT_SECRET=your_jwt_secret_key
```

## Database Schema Overview

The application uses the following main tables:

### 1. `users`
- Stores user account information
- Includes authentication data and user roles

### 2. `user_history`
- Stores speech recognition results
- Links recognized text with user sessions
- Tracks input types (live_speech, audio_upload, text_input)

### 3. `gesture_history`
- Stores detected gestures for each speech entry
- Links to user_history entries
- Includes gesture type (pose, alphanumeric) and position data

### 4. `feedback`
- Stores user feedback and ratings
- Includes sentiment analysis data

### 5. `scenarios`
- Stores user-created scenarios (future feature)

## Quick Setup

### Option 1: Automatic Setup (Recommended)

1. **Install dependencies:**
   ```bash
   cd backend
   npm install
   ```

2. **Initialize the database:**
   ```bash
   npm run init-db
   ```

   This command will:
   - Create all necessary tables
   - Set up proper indexes and foreign keys
   - Insert default admin and test users
   - Display database statistics

### Option 2: Manual Setup

1. **Create the database:**
   ```sql
   CREATE DATABASE v2g_interface CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. **Run the schema file manually:**
   ```bash
   mysql -u your_username -p v2g_interface < schema.sql
   ```

## Database Initialization Commands

```bash
# Standard initialization
npm run init-db

# Force re-initialization (drops existing data)
npm run init-db-force

# Start the development server
npm run dev

# Start the production server
npm start
```

## Default Users

After initialization, these default users are available:

| Email | Password | Role |
|-------|----------|------|
| admin@v2g.com | admin123 | admin |
| user@v2g.com | user123 | user |

**⚠️ Important:** Change these default passwords in production!

## Features Implementation

### Speech Recognition Storage
- ✅ Live speech recognition results are automatically saved
- ✅ Audio file uploads are processed and stored
- ✅ All detected gestures are stored with position data
- ✅ History includes input type tracking

### Gesture Detection & Storage
- ✅ Pose gestures (Hello, Thank you, Stop, etc.)
- ✅ Alphanumeric gestures (A-Z, 0-9)
- ✅ Gesture-to-text mapping
- ✅ Image path storage for gesture visualization

### User History Management
- ✅ Complete speech and gesture history
- ✅ Filtering by input type
- ✅ Statistics and analytics
- ✅ User-specific data isolation

## Troubleshooting

### Connection Issues
1. Verify MySQL service is running
2. Check database credentials in `.env`
3. Ensure database `v2g_interface` exists
4. Verify user has proper permissions

### Table Creation Errors
```bash
# If tables already exist, use force initialization
npm run init-db-force
```

### Permission Errors
```sql
-- Grant necessary permissions to your database user
GRANT ALL PRIVILEGES ON v2g_interface.* TO 'your_username'@'localhost';
FLUSH PRIVILEGES;
```

## Database Maintenance

### Backup
```bash
mysqldump -u username -p v2g_interface > backup.sql
```

### Restore
```bash
mysql -u username -p v2g_interface < backup.sql
```

### Statistics Query
```sql
SELECT 
    (SELECT COUNT(*) FROM users) as total_users,
    (SELECT COUNT(*) FROM user_history) as total_history,
    (SELECT COUNT(*) FROM gesture_history) as total_gestures,
    (SELECT COUNT(*) FROM feedback) as total_feedback;
```

## Performance Optimization

The schema includes these optimizations:
- ✅ Proper indexes on frequently queried columns
- ✅ Foreign key constraints for data integrity
- ✅ Optimized data types
- ✅ Cascading deletes for cleanup

## API Integration

The database integrates with these API endpoints:

- `POST /api/history` - Store speech recognition results
- `GET /api/history/:user_id` - Retrieve user history with gestures
- `GET /api/history/:user_id/gesture-stats` - Get gesture statistics
- `DELETE /api/history/:history_id` - Delete history entries

## Development Notes

- Use transactions for operations that modify multiple tables
- Always include proper error handling
- Test with sample data before production deployment
- Monitor database performance with real user data

For additional support, refer to the main README.md or contact the development team. 