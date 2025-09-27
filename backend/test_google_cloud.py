#!/usr/bin/env python3
"""
Test script to verify Google Cloud Speech API setup
"""

import os
import sys
import json

def test_credentials():
    """Test if credentials file exists and is valid"""
    print("🔍 Testing Google Cloud Speech API setup...")
    
    # Check credentials file
    creds_path = os.path.join(os.path.dirname(__file__), 'google-credentials.json')
    print(f"📁 Looking for credentials at: {creds_path}")
    
    if not os.path.exists(creds_path):
        print("❌ Credentials file not found!")
        return False
    
    # Check if file is valid JSON
    try:
        with open(creds_path, 'r') as f:
            creds_data = json.load(f)
            print(f"✅ Valid credentials file found")
            print(f"📊 Project ID: {creds_data.get('project_id', 'Not found')}")
            print(f"📧 Service Account: {creds_data.get('client_email', 'Not found')}")
    except Exception as e:
        print(f"❌ Invalid credentials file: {e}")
        return False
    
    # Set environment variable
    os.environ['GOOGLE_APPLICATION_CREDENTIALS'] = creds_path
    print(f"🔑 Environment variable set")
    
    # Test Google Cloud Speech client
    try:
        from google.cloud import speech
        from google.oauth2 import service_account
        
        print("📦 Google Cloud libraries imported successfully")
        
        # Test client initialization
        client = speech.SpeechClient()
        print("✅ Google Cloud Speech client initialized successfully")
        
        print("🎉 Google Cloud Speech API setup is working!")
        return True
        
    except Exception as e:
        print(f"❌ Failed to initialize Google Cloud Speech client: {e}")
        return False

if __name__ == "__main__":
    success = test_credentials()
    if success:
        print("\n✅ All tests passed! Audio processing should work.")
        sys.exit(0)
    else:
        print("\n❌ Setup failed. Please check your configuration.")
        sys.exit(1) 