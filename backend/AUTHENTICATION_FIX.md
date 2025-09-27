# 🔧 Authentication Fix Guide

This guide will help you fix the login issues and ensure your V2G Interface authentication system works correctly.

## 🚨 Issues Found and Fixed:

1. ❌ **Wrong bcrypt hashes** in default users
2. ❌ **Missing JWT_SECRET** handling  
3. ❌ **Missing user data storage** in frontend
4. ❌ **Database connection verification** needed

## 🛠️ Step-by-Step Fix:

### Step 1: Verify Database Configuration

1. **Create/Update `.env` file** in the `backend` directory:
```env
# Database Configuration (REQUIRED)
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=v2g_interface
DB_PORT=3306

# Server Configuration
PORT=5000

# JWT Secret (REQUIRED for authentication)
JWT_SECRET=your-super-secret-jwt-key-for-v2g-interface-2024
```

### Step 2: Test Database Connection

```bash
cd backend
npm install
node -e "
import pool from './db.js';
pool.query('SELECT DATABASE() as db_name, COUNT(*) as user_count FROM users')
  .then(([result]) => console.log('✅ DB Connected:', result[0]))
  .catch(err => console.log('❌ DB Error:', err.message));
"
```

### Step 3: Initialize/Reset Database

Choose one option:

**Option A: Fresh Setup**
```bash
npm run init-db
```

**Option B: Reset Users Only**
```bash
npm run reset-users
```

**Option C: Force Complete Reset**
```bash
npm run init-db-force
```

### Step 4: Verify Authentication

**Test API endpoint:**
```bash
curl -X GET http://localhost:5000/api/auth/test-db
```

**Expected response:**
```json
{
  "success": true,
  "database": "v2g_interface",
  "user_count": 2,
  "message": "Database connection successful"
}
```

### Step 5: Test Login

**Start the servers:**
```bash
# Terminal 1: Backend
cd backend
npm run dev

# Terminal 2: Frontend  
cd frontend
npm start
```

**Login credentials:**
- **Admin:** `admin@v2g.com` / `admin123`
- **User:** `user@v2g.com` / `user123`

## 🔍 Troubleshooting

### Problem: "Invalid credentials" error

**Check 1: Database Connection**
```bash
npm run reset-users
```

**Check 2: Password Verification**
```bash
node -e "
import bcrypt from 'bcryptjs';
import pool from './db.js';

async function test() {
  const [users] = await pool.query('SELECT * FROM users WHERE email = ?', ['admin@v2g.com']);
  if (users.length > 0) {
    const isValid = await bcrypt.compare('admin123', users[0].password);
    console.log('Password valid:', isValid ? '✅' : '❌');
    console.log('Stored hash:', users[0].password);
  } else {
    console.log('❌ User not found');
  }
}
test();
"
```

### Problem: "Server error" during login

**Check console logs:**
```bash
cd backend
npm run dev
# Watch for error messages
```

**Common issues:**
- Missing JWT_SECRET in .env
- Database connection failure
- Wrong database name

### Problem: Frontend doesn't store user data

**Check browser localStorage after login:**
```javascript
// Open browser console and check:
console.log('Token:', localStorage.getItem('token'));
console.log('User ID:', localStorage.getItem('userId'));
console.log('User Role:', localStorage.getItem('userRole'));
```

## 🎯 What Was Fixed:

### Backend Changes:
- ✅ **Enhanced auth routes** with better error handling
- ✅ **JWT_SECRET fallback** for missing environment variable
- ✅ **Password hash verification** with bcryptjs 12 rounds
- ✅ **Database connection testing** endpoint
- ✅ **Console logging** for debugging
- ✅ **User status checking** (active users only)

### Frontend Changes:
- ✅ **User data storage** in localStorage
- ✅ **Proper token handling**
- ✅ **Enhanced error display**

### Database Changes:
- ✅ **Correct password hashes** for default users
- ✅ **Proper table structure** with indexes
- ✅ **Foreign key constraints** for data integrity

## 🚀 Quick Commands Reference:

```bash
# Setup and initialization
npm install                  # Install dependencies
npm run init-db             # Initialize database
npm run reset-users         # Reset user passwords
npm run generate-hashes     # Generate new password hashes

# Development
npm run dev                 # Start backend server
npm start                   # Start frontend (from frontend directory)

# Testing
curl -X GET http://localhost:5000/api/auth/test-db    # Test DB connection
curl -X POST http://localhost:5000/api/auth/login \   # Test login
  -H "Content-Type: application/json" \
  -d '{"email":"admin@v2g.com","password":"admin123"}'
```

## 📊 Expected Results:

After following this guide:

1. ✅ **Database connected** to `v2g_interface`
2. ✅ **Default users created** with working passwords
3. ✅ **Login working** for both admin and user accounts
4. ✅ **User data stored** in localStorage
5. ✅ **Navigation working** based on user role
6. ✅ **Speech recognition history** linked to user ID

## 🆘 Still Having Issues?

1. **Check database exists:**
   ```sql
   SHOW DATABASES LIKE 'v2g_interface';
   ```

2. **Verify user permissions:**
   ```sql
   SHOW GRANTS FOR 'your_username'@'localhost';
   ```

3. **Check server logs** for specific error messages

4. **Verify all environment variables** are set correctly

5. **Test with curl commands** to isolate frontend vs backend issues

---

**Default Login Credentials:**
- Admin: `admin@v2g.com` / `admin123`
- User: `user@v2g.com` / `user123`

**⚠️ Important:** Change these passwords in production! 