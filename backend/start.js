import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

console.log('🚀 Starting V2G Backend Server...\n');

// Check required files
const requiredFiles = [
  'google-credentials.json',
  'dataset/train/pose',
  'dataset/train/alphanumeric'
];

console.log('📋 Checking required files and directories...');
let allFilesExist = true;

for (const filePath of requiredFiles) {
  const fullPath = path.join(__dirname, filePath);
  if (fs.existsSync(fullPath)) {
    console.log(`✅ ${filePath}`);
  } else {
    console.log(`❌ ${filePath} - Missing!`);
    allFilesExist = false;
  }
}

if (!allFilesExist) {
  console.log('\n⚠️  Some required files are missing. The server may not work correctly.');
}

// Check package.json dependencies
console.log('\n📦 Checking dependencies...');
try {
  const packageJson = JSON.parse(fs.readFileSync(path.join(__dirname, 'package.json'), 'utf8'));
  const requiredDeps = ['express', 'cors', 'multer', 'mysql2', '@google-cloud/speech'];
  
  for (const dep of requiredDeps) {
    if (packageJson.dependencies[dep]) {
      console.log(`✅ ${dep}: ${packageJson.dependencies[dep]}`);
    } else {
      console.log(`❌ ${dep} - Not installed!`);
    }
  }
} catch (error) {
  console.log('❌ Error reading package.json');
}

console.log('\n🔌 Starting Express server...');

// Import and start the main server
import('./index.js').then(() => {
  console.log('\n✨ Server startup complete!');
  console.log('🌐 API Endpoints:');
  console.log('   Health Check: http://localhost:5000/health');
  console.log('   Gesture Test: http://localhost:5000/api/gesture/test');
  console.log('   Admin Panel: http://localhost:3000/admin-dash');
}).catch(error => {
  console.error('\n💥 Server startup failed:', error);
  process.exit(1);
}); 