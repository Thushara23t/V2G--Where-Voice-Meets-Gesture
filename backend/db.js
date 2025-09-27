import mysql from 'mysql2/promise';
import dotenv from 'dotenv';
dotenv.config();

const dbConfig = {
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'v2g_interface',
  port: process.env.DB_PORT || 3306,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  acquireTimeout: 60000,
  timeout: 60000,
  reconnect: true
};

const pool = mysql.createPool(dbConfig);

// Test the connection and provide helpful error messages
const testConnection = async () => {
  try {
    const connection = await pool.getConnection();
    console.log('✅ Database connected successfully');
    connection.release();
  } catch (error) {
    console.error('❌ Database connection failed:');
    console.error('Error:', error.message);
    
    if (error.code === 'ECONNREFUSED') {
      console.error('\n🔧 To fix this issue:');
      console.error('1. Make sure MySQL/MariaDB is installed and running');
      console.error('2. Start MySQL service:');
      console.error('   Windows: net start mysql');
      console.error('   Linux: sudo systemctl start mysql');
      console.error('   macOS: brew services start mysql');
      console.error('3. Check your .env file database settings');
      console.error('4. Run database setup: npm run init-db');
    } else if (error.code === 'ER_ACCESS_DENIED_ERROR') {
      console.error('\n🔧 Database access denied:');
      console.error('1. Check username and password in .env file');
      console.error('2. Make sure the database user has proper permissions');
    } else if (error.code === 'ER_BAD_DB_ERROR') {
      console.error('\n🔧 Database does not exist:');
      console.error('1. Create the database: CREATE DATABASE v2g_interface;');
      console.error('2. Run database setup: npm run init-db');
    }
    console.error('\n');
  }
};

// Test connection on startup
testConnection();

export default pool;
