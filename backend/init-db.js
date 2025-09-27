import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';
import pool from './db.js';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

async function initializeDatabase() {
  console.log('🚀 Starting database initialization...');
  
  try {
    // Read the schema file
    const schemaPath = path.join(__dirname, 'schema.sql');
    const schema = fs.readFileSync(schemaPath, 'utf8');
    
    // Split the schema into individual statements
    const statements = schema
      .split(';')
      .map(stmt => stmt.trim())
      .filter(stmt => stmt.length > 0);
    
    console.log(`📝 Found ${statements.length} SQL statements to execute`);
    
    // Execute each statement
    for (let i = 0; i < statements.length; i++) {
      const statement = statements[i];
      console.log(`⚡ Executing statement ${i + 1}/${statements.length}...`);
      
      try {
        await pool.query(statement);
        console.log(`✅ Statement ${i + 1} executed successfully`);
      } catch (error) {
        // Some statements might fail if tables already exist, that's okay
        if (error.code === 'ER_TABLE_EXISTS_ERROR' || error.code === 'ER_DUP_ENTRY') {
          console.log(`⚠️  Statement ${i + 1} skipped (already exists): ${error.message}`);
        } else {
          console.error(`❌ Error executing statement ${i + 1}:`, error.message);
          throw error;
        }
      }
    }
    
    console.log('🎉 Database initialization completed successfully!');
    
    // Test the database connection and show some stats
    console.log('\n📊 Database Statistics:');
    
    try {
      const [userCount] = await pool.query('SELECT COUNT(*) as count FROM users');
      console.log(`👥 Users: ${userCount[0].count}`);
      
      const [historyCount] = await pool.query('SELECT COUNT(*) as count FROM user_history');
      console.log(`📜 History entries: ${historyCount[0].count}`);
      
      const [gestureCount] = await pool.query('SELECT COUNT(*) as count FROM gesture_history');
      console.log(`🤟 Gesture records: ${gestureCount[0].count}`);
      
      const [feedbackCount] = await pool.query('SELECT COUNT(*) as count FROM feedback');
      console.log(`💬 Feedback entries: ${feedbackCount[0].count}`);
      
    } catch (statsError) {
      console.log('📊 Unable to fetch statistics (tables might not exist yet)');
    }
    
  } catch (error) {
    console.error('💥 Database initialization failed:', error);
    throw error;
  }
}

// Check command line arguments
const args = process.argv.slice(2);
const forceInit = args.includes('--force');

if (forceInit) {
  console.log('🔄 Force initialization requested...');
}

// Run initialization
initializeDatabase()
  .then(() => {
    console.log('\n✨ Database is ready for use!');
    console.log('💡 You can now start your application.');
    process.exit(0);
  })
  .catch((error) => {
    console.error('\n💥 Failed to initialize database:', error);
    console.log('\n🔧 Please check your database connection settings in .env file:');
    console.log('   - DB_HOST');
    console.log('   - DB_USER');
    console.log('   - DB_PASSWORD');
    console.log('   - DB_NAME');
    console.log('   - DB_PORT');
    process.exit(1);
  }); 