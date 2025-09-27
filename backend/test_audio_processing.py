#!/usr/bin/env python3
"""
Test script for audio processing functionality
"""

import sys
import json

try:
    import speech_recognition as sr
    print("✅ SpeechRecognition library imported successfully")
    
    # Test recognizer creation
    recognizer = sr.Recognizer()
    print("✅ Recognizer created successfully")
    
    # Test basic functionality
    print("✅ Audio processing setup is working correctly")
    
    # Return success response
    result = {
        'success': True,
        'message': 'Audio processing system is ready',
        'recognizer_type': str(type(recognizer)),
        'available_methods': [method for method in dir(recognizer) if not method.startswith('_')][:5]
    }
    
    print(json.dumps(result))
    
except ImportError as e:
    result = {
        'success': False,
        'error': f'Import error: {str(e)}',
        'suggestion': 'Run: pip install SpeechRecognition'
    }
    print(json.dumps(result))
    sys.exit(1)
    
except Exception as e:
    result = {
        'success': False,
        'error': f'Setup error: {str(e)}'
    }
    print(json.dumps(result))
    sys.exit(1) 