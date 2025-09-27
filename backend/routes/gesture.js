import express from 'express';
import fs from 'fs';
import path from 'path';
import multer from 'multer';
import { fileURLToPath } from 'url';

const router = express.Router();

// Test endpoint to verify gesture API is working
router.get('/test', (req, res) => {
  res.json({
    success: true,
    message: 'Gesture API is working correctly',
    timestamp: new Date().toISOString(),
    routes: [
      'GET /api/gesture/test',
      'GET /api/gesture/available', 
      'GET /api/gesture/random/:type/:gesture',
      'GET /api/gesture/image/:type/:gesture/:filename',
      'POST /api/gesture/add',
      'POST /api/gesture/analyze-text',
      'DELETE /api/gesture/delete/:type/:name'
    ]
  });
});
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Configure multer for image uploads
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    const { type, name } = req.body;
    const gestureDir = path.join(__dirname, '..', 'dataset', 'train', type, name);
    
    // Create directory if it doesn't exist
    if (!fs.existsSync(gestureDir)) {
      fs.mkdirSync(gestureDir, { recursive: true });
    }
    
    cb(null, gestureDir);
  },
  filename: (req, file, cb) => {
    // Generate unique filename with timestamp
    const timestamp = Date.now();
    const ext = path.extname(file.originalname);
    cb(null, `Image_${timestamp}${ext}`);
  }
});

const upload = multer({
  storage: storage,
  limits: {
    fileSize: 5 * 1024 * 1024 // 5MB limit
  },
  fileFilter: (req, file, cb) => {
    // Check if file is an image
    if (file.mimetype.startsWith('image/')) {
      cb(null, true);
    } else {
      cb(new Error('Only image files are allowed!'), false);
    }
  }
});

      // Define gesture categories and their keywords
    const POSE_GESTURES = [
      'Yes', 'stop', 'Perfect', 'peace', 'palm', 'ok', 'No', 
      'mute', 'like', 'Hello', 'dislike', 'call', 'Bye', 
    ].map(g => g.toLowerCase()); // Convert all to lowercase for consistency

const ALPHANUMERIC_GESTURES = [
  '0', '1', '2', '3', '4', '5', '6', '7', '8', '9',
  'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
  'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '_'
];

// Function to add new gesture to appropriate list
const addGestureToList = (name, type) => {
  if (type === 'pose') {
    if (!POSE_GESTURES.includes(name)) {
      POSE_GESTURES.push(name);
    }
  } else if (type === 'alphanumeric') {
    if (!ALPHANUMERIC_GESTURES.includes(name)) {
      ALPHANUMERIC_GESTURES.push(name);
    }
  }
};

// Get available images for a specific gesture
const getGestureImages = (gestureType, gestureName) => {
  const datasetPath = path.join(__dirname, '..', 'dataset');
  // Convert gesture name to lowercase to match folder structure
  const normalizedGestureName = gestureName.toLowerCase();
  const gesturePath = path.join(datasetPath, 'train', gestureType, normalizedGestureName);
  
  console.log(`Looking for images in: ${gesturePath}`);
  
  try {
    if (fs.existsSync(gesturePath)) {
      console.log(`Found gesture directory: ${gesturePath}`);
      const files = fs.readdirSync(gesturePath);
      console.log(`Found ${files.length} files in directory`);
      
      const imageFiles = files.filter(file => 
        file.toLowerCase().endsWith('.jpg') || 
        file.toLowerCase().endsWith('.png') || 
        file.toLowerCase().endsWith('.jpeg') ||
        file.toLowerCase().endsWith('.gif') ||
        file.toLowerCase().endsWith('.bmp')
      );
      console.log(`Found ${imageFiles.length} image files`);
      return imageFiles.slice(0, 100); // Return max 100 images per gesture
    } else {
      console.log(`Directory not found: ${gesturePath}`);
    }
  } catch (error) {
    console.error(`Error reading gesture images for ${gestureName}:`, error);
    console.error('Full error:', error);
  }
  return [];
};

// Analyze text and find gesture matches
const analyzeTextForGestures = (text) => {
  const words = text.toLowerCase().split(/\s+/);
  const detectedGestures = [];

  // Check for pose gestures (including multi-word gestures)
  const textLower = text.toLowerCase();
  console.log('Analyzing text:', textLower);
  console.log('Available gestures:', POSE_GESTURES);
  
  POSE_GESTURES.forEach(gesture => {
    // For searching in text, use lowercase version of gesture name
    const gestureSearch = gesture.toLowerCase();
    console.log(`Checking for gesture: "${gestureSearch}"`);
    
    if (textLower.includes(gestureSearch)) {
      console.log(`Found match for: "${gestureSearch}"`);
      // Use the gesture name as-is for file system access (keeping spaces)
      const images = getGestureImages('pose', gesture);
      console.log(`Found ${images.length} images for gesture "${gesture}"`);
      
      if (images.length > 0) {
        detectedGestures.push({
          type: 'pose',
          word: gesture, // Keep original format for internal use
          images: images,
          position: textLower.indexOf(gestureSearch),
          displayWord: gesture // Use original gesture name for display
        });
        console.log(`Added gesture "${gesture}" to detected gestures`);
      }
    }
  });

  // Check for alphanumeric characters
  for (let char of text.toLowerCase()) {
    if (ALPHANUMERIC_GESTURES.includes(char)) {
      const folderName = char === '_' ? '_' : char.toUpperCase();
      const images = getGestureImages('alphanumeric', folderName);
      if (images.length > 0) {
        detectedGestures.push({
          type: 'alphanumeric',
          word: char,
          images: images,
          position: text.toLowerCase().indexOf(char)
        });
      }
    }
  }

  return detectedGestures;
};

// Route to analyze text and return gesture suggestions
router.post('/analyze-text', (req, res) => {
  try {
    const { text } = req.body;
    
    if (!text) {
      return res.status(400).json({ error: 'Text is required' });
    }

    const gestures = analyzeTextForGestures(text);
    
    res.json({
      success: true,
      originalText: text,
      detectedGestures: gestures,
      gestureCount: gestures.length
    });
  } catch (error) {
    console.error('Error analyzing text:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// Route to serve gesture images
router.get('/image/:type/:gesture/:filename', (req, res) => {
  try {
    const { type, gesture, filename } = req.params;
    
    // Validate gesture type
    if (!['pose', 'alphanumeric'].includes(type)) {
      return res.status(400).json({ error: 'Invalid gesture type' });
    }

    const imagePath = path.resolve(__dirname, '..', 'dataset', 'train', type, gesture, filename);
    
    if (fs.existsSync(imagePath)) {
      // Set proper CORS headers for images
      res.setHeader('Access-Control-Allow-Origin', '*');
      res.setHeader('Access-Control-Allow-Methods', 'GET');
      res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
      
      // Set proper content type and cache headers
      res.setHeader('Content-Type', 'image/jpeg');
      res.setHeader('Cache-Control', 'public, max-age=3600');
      res.setHeader('Content-Disposition', 'inline');
      
      res.sendFile(imagePath);
    } else {
      res.status(404).json({ error: 'Image not found' });
    }
  } catch (error) {
    console.error('Error serving image:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// Route to get all available gestures
router.get('/available', (req, res) => {
  try {
    const availableGestures = {
      pose: [],
      alphanumeric: []
    };

    // Get pose gestures
    POSE_GESTURES.forEach(gesture => {
      const images = getGestureImages('pose', gesture);
      if (images.length > 0) {
        availableGestures.pose.push({
          name: gesture,
          imageCount: images.length,
          displayName: gesture.replace('_', ' ').toUpperCase()
        });
      }
    });

    // Get alphanumeric gestures
    ALPHANUMERIC_GESTURES.forEach(gesture => {
      const folderName = gesture === '_' ? '_' : gesture.toUpperCase();
      const images = getGestureImages('alphanumeric', folderName);
      if (images.length > 0) {
        availableGestures.alphanumeric.push({
          name: folderName,
          imageCount: images.length,
          displayName: gesture.toUpperCase()
        });
      }
    });

    res.json({
      success: true,
      availableGestures,
      totalPoseGestures: availableGestures.pose.length,
      totalAlphanumericGestures: availableGestures.alphanumeric.length
    });
  } catch (error) {
    console.error('Error getting available gestures:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// Route to get random gesture image for a specific gesture
router.get('/random/:type/:gesture', (req, res) => {
  try {
    const { type, gesture } = req.params;
    
    console.log(`🖼️ Requesting random image for ${type}/${gesture}`);
    
    const images = getGestureImages(type, gesture);
    if (images.length === 0) {
      console.log(`❌ No images found for ${type}/${gesture}`);
      return res.status(404).json({ error: 'No images found for this gesture' });
    }

    const randomImage = images[Math.floor(Math.random() * images.length)];
    const imagePath = path.resolve(__dirname, '..', 'dataset', 'train', type, gesture, randomImage);
    
    console.log(`📁 Looking for image at: ${imagePath}`);
    
    if (fs.existsSync(imagePath)) {
      console.log(`✅ Serving image: ${randomImage}`);
      
      // Set proper CORS headers for images
      res.setHeader('Access-Control-Allow-Origin', '*');
      res.setHeader('Access-Control-Allow-Methods', 'GET');
      res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
      
      // Set proper content type and cache headers
      res.setHeader('Content-Type', 'image/jpeg');
      res.setHeader('Cache-Control', 'public, max-age=3600');
      res.setHeader('Content-Disposition', 'inline');
      
      res.sendFile(imagePath);
    } else {
      console.log(`❌ Image file not found: ${imagePath}`);
      res.status(404).json({ error: 'Image not found' });
    }
  } catch (error) {
    console.error('Error serving random image:', error);
    res.status(500).json({ error: 'Internal server error' });
  }
});

// Route to add a new gesture
router.post('/add', upload.single('image'), (req, res) => {
  try {
    const { name, type, description } = req.body;
    const imageFile = req.file;

    // Validate required fields
    if (!name || !type || !imageFile) {
      return res.status(400).json({ 
        success: false,
        error: 'Name, type, and image are required' 
      });
    }

    // Validate gesture type
    if (!['pose', 'alphanumeric'].includes(type)) {
      return res.status(400).json({ 
        success: false,
        error: 'Type must be either "pose" or "alphanumeric"' 
      });
    }

    // Format the gesture name for storage
    const formattedName = type === 'pose' 
      ? name.trim().toLowerCase().replace(/\s+/g, '_') // Convert spaces to underscores for pose gestures
      : name.trim().toUpperCase(); // Uppercase for alphanumeric gestures

    // Create gesture directory if it doesn't exist
    const gestureDir = path.join(__dirname, '..', 'dataset', 'train', type, formattedName);
    if (!fs.existsSync(gestureDir)) {
      fs.mkdirSync(gestureDir, { recursive: true });
    }

    // Also create test directory for consistency
    const testDir = path.join(__dirname, '..', 'dataset', 'test', type, formattedName);
    if (!fs.existsSync(testDir)) {
      fs.mkdirSync(testDir, { recursive: true });
    }

    // Add gesture to appropriate list
    addGestureToList(formattedName, type);

    console.log(`✅ New ${type} gesture "${name}" added successfully`);
    console.log(`📁 Image saved to: ${imageFile.path}`);

    res.json({
      success: true,
      message: 'Gesture added successfully',
      gesture: {
        name: name,
        type: type,
        description: description || '',
        imagePath: imageFile.path,
        filename: imageFile.filename
      }
    });

  } catch (error) {
    console.error('Error adding gesture:', error);
    
    if (error.message.includes('Only image files')) {
      return res.status(400).json({ 
        success: false,
        error: 'Only image files are allowed' 
      });
    }
    
    res.status(500).json({ 
      success: false,
      error: 'Internal server error while adding gesture' 
    });
  }
});

// Route to delete a gesture
router.delete('/delete/:type/:name', (req, res) => {
  try {
    const { type, name } = req.params;
    
    // Validate gesture type
    if (!['pose', 'alphanumeric'].includes(type)) {
      return res.status(400).json({ 
        success: false,
        error: 'Invalid gesture type' 
      });
    }

    // Check if gesture directory exists
    const gesturePath = path.join(__dirname, '..', 'dataset', 'train', type, name);
    
    if (!fs.existsSync(gesturePath)) {
      return res.status(404).json({ 
        success: false,
        error: 'Gesture not found' 
      });
    }

    // Remove gesture directory and all images
    fs.rmSync(gesturePath, { recursive: true, force: true });

    // Remove from gesture list
    if (type === 'pose') {
      const index = POSE_GESTURES.indexOf(name);
      if (index > -1) {
        POSE_GESTURES.splice(index, 1);
      }
    } else {
      const index = ALPHANUMERIC_GESTURES.indexOf(name);
      if (index > -1) {
        ALPHANUMERIC_GESTURES.splice(index, 1);
      }
    }

    console.log(`🗑️ Gesture "${name}" (${type}) deleted successfully`);

    res.json({
      success: true,
      message: 'Gesture deleted successfully'
    });

  } catch (error) {
    console.error('Error deleting gesture:', error);
    res.status(500).json({ 
      success: false,
      error: 'Internal server error while deleting gesture' 
    });
  }
});

export default router;