import bcrypt from 'bcryptjs';

async function generateHashes() {
  console.log('🔐 Generating bcrypt hashes...\n');
  
  try {
    // Generate hash for admin123
    const adminHash = await bcrypt.hash('admin123', 12);
    console.log('Admin password (admin123):');
    console.log(adminHash);
    console.log('');
    
    // Generate hash for user123
    const userHash = await bcrypt.hash('user123', 12);
    console.log('User password (user123):');
    console.log(userHash);
    console.log('');
    
    // Test the hashes
    const adminTest = await bcrypt.compare('admin123', adminHash);
    const userTest = await bcrypt.compare('user123', userHash);
    
    console.log('🧪 Hash verification:');
    console.log('Admin hash valid:', adminTest ? '✅' : '❌');
    console.log('User hash valid:', userTest ? '✅' : '❌');
    
    console.log('\n📄 Copy these for schema.sql:');
    console.log('Admin hash:', adminHash);
    console.log('User hash:', userHash);
    
  } catch (error) {
    console.error('❌ Error generating hashes:', error);
  }
}

generateHashes(); 