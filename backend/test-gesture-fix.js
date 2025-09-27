import fetch from 'node-fetch';

const testGestureAPI = async () => {
  console.log('🧪 Testing Gesture API after URL fixes...\n');

  const baseURL = 'http://localhost:5000';
  
  const tests = [
    {
      name: 'Test gesture text analysis',
      method: 'POST',
      url: `${baseURL}/api/gesture/analyze-text`,
      body: { text: 'hello yes thank you' },
      description: 'Testing text analysis for gesture detection'
    },
    {
      name: 'Test available gestures',
      method: 'GET', 
      url: `${baseURL}/api/gesture/available`,
      description: 'Getting list of available gestures'
    },
    {
      name: 'Test random pose image',
      method: 'GET',
      url: `${baseURL}/api/gesture/random/pose/Hello`,
      description: 'Getting random image for Hello gesture'
    },
    {
      name: 'Test random letter image', 
      method: 'GET',
      url: `${baseURL}/api/gesture/random/alphanumeric/A`,
      description: 'Getting random image for letter A'
    }
  ];

  for (const test of tests) {
    try {
      console.log(`📋 ${test.name}`);
      console.log(`   ${test.description}`);
      console.log(`   ${test.method} ${test.url}`);
      
      const options = {
        method: test.method,
        headers: {
          'Content-Type': 'application/json'
        }
      };
      
      if (test.body) {
        options.body = JSON.stringify(test.body);
      }
      
      const response = await fetch(test.url, options);
      console.log(`   Status: ${response.status} ${response.statusText}`);
      
      if (response.ok) {
        if (test.method === 'GET' && test.url.includes('/random/')) {
          console.log(`   ✅ Image served successfully`);
          console.log(`   Content-Type: ${response.headers.get('content-type')}`);
        } else {
          const data = await response.json();
          console.log(`   ✅ Success: ${JSON.stringify(data, null, 2)}`);
        }
      } else {
        const error = await response.text();
        console.log(`   ❌ Error: ${error}`);
      }
      
    } catch (error) {
      console.log(`   💥 Failed: ${error.message}`);
    }
    
    console.log('');
  }
  
  console.log('🏁 Gesture API testing complete!');
};

testGestureAPI(); 