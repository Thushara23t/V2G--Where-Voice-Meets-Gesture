import bcrypt from 'bcryptjs';
import pool from './db.js';

async function resetUsers() {
  console.log('🔄 Resetting users with correct password hashes...\n');
  
  try {
    // Generate proper hashes
    const adminHash = await bcrypt.hash('admin123', 12);
    const userHash = await bcrypt.hash('user123', 12);
    
    console.log('🔐 Generated password hashes');
    
    // Delete existing users
    await pool.query('DELETE FROM users WHERE email IN (?, ?)', ['admin@v2g.com', 'user@v2g.com']);
    console.log('🗑️  Deleted existing default users');
    
    // Insert users with correct hashes
    await pool.query(`
      INSERT INTO users (name, email, password, role, status) VALUES 
      (?, ?, ?, 'admin', 'active'),
      (?, ?, ?, 'user', 'active')
    `, [
      'Administrator', 'admin@v2g.com', adminHash,
      'Test User', 'user@v2g.com', userHash
    ]);
    
    console.log('✅ Inserted users with correct password hashes');
    
    // Test the passwords
    console.log('\n🧪 Testing password verification:');
    
    const [users] = await pool.query('SELECT * FROM users WHERE email IN (?, ?)', ['admin@v2g.com', 'user@v2g.com']);
    
    for (const user of users) {
      const testPassword = user.email === 'admin@v2g.com' ? 'admin123' : 'user123';
      const isValid = await bcrypt.compare(testPassword, user.password);
      console.log(`${user.email} (${testPassword}): ${isValid ? '✅ Valid' : '❌ Invalid'}`);
    }
    
    // Show database info
    const [dbInfo] = await pool.query('SELECT DATABASE() as db_name');
    const [userCount] = await pool.query('SELECT COUNT(*) as count FROM users');
    
    console.log('\n📊 Database Info:');
    console.log(`Database: ${dbInfo[0].db_name}`);
    console.log(`Total Users: ${userCount[0].count}`);
    
    console.log('\n🎉 Users reset successfully!');
    console.log('You can now login with:');
    console.log('  Admin: admin@v2g.com / admin123');
    console.log('  User:  user@v2g.com / user123');
    
  } catch (error) {
    console.error('❌ Error resetting users:', error);
    throw error;
  }
}

resetUsers()
  .then(() => {
    console.log('\n✨ Reset completed successfully!');
    process.exit(0);
  })
  .catch((error) => {
    console.error('\n💥 Reset failed:', error);
    process.exit(1);
  }); 