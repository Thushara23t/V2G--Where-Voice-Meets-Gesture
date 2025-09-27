const fetch = require('node-fetch');
const fs = require('fs');

const testImageServing = async () => {
  try {
    console.log('🧪 Testing image serving...');
    
    // Test random pose image
    console.log('\n📸 Testing pose image: Hello');
    const poseResponse = await fetch('http://localhost:5000/api/gesture/random/pose/Hello');
    console.log(`Status: ${poseResponse.status}`);
    console.log(`Headers:`, Object.fromEntries(poseResponse.headers.entries()));
    
    if (poseResponse.ok) {
      console.log('✅ Pose image request successful');
    } else {
      console.log('❌ Pose image request failed');
      console.log(await poseResponse.text());
    }
    
    // Test random alphanumeric image
    console.log('\n📸 Testing alphanumeric image: A');
    const alphaResponse = await fetch('http://localhost:5000/api/gesture/random/alphanumeric/A');
    console.log(`Status: ${alphaResponse.status}`);
    console.log(`Headers:`, Object.fromEntries(alphaResponse.headers.entries()));
    
    if (alphaResponse.ok) {
      console.log('✅ Alphanumeric image request successful');
    } else {
      console.log('❌ Alphanumeric image request failed');
      console.log(await alphaResponse.text());
    }
    
    // Test available gestures endpoint
    console.log('\n📋 Testing available gestures endpoint');
    const gesturesResponse = await fetch('http://localhost:5000/api/gesture/available');
    console.log(`Status: ${gesturesResponse.status}`);
    
    if (gesturesResponse.ok) {
      const gestures = await gesturesResponse.json();
      console.log('✅ Available gestures request successful');
      console.log(`Pose gestures: ${gestures.totalPoseGestures}`);
      console.log(`Alphanumeric gestures: ${gestures.totalAlphanumericGestures}`);
    } else {
      console.log('❌ Available gestures request failed');
    }
    
  } catch (error) {
    console.error('🚨 Test failed:', error.message);
  }
};

testImageServing(); 