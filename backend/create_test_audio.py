#!/usr/bin/env python3
"""
Create a simple test WAV file for testing speech recognition
"""

import wave
import struct
import math
import sys

def create_test_wav(filename, duration=2, sample_rate=16000):
    """
    Create a simple test WAV file with a sine wave tone
    This will serve as a basic audio file for testing the upload functionality
    """
    try:
        # Create a simple sine wave
        frames = []
        for i in range(int(duration * sample_rate)):
            # Generate a 440Hz tone (A note)
            value = int(32767 * math.sin(2 * math.pi * 440 * i / sample_rate))
            frames.append(struct.pack('<h', value))
        
        # Write WAV file
        with wave.open(filename, 'wb') as wav_file:
            wav_file.setnchannels(1)  # Mono
            wav_file.setsampwidth(2)  # 2 bytes per sample
            wav_file.setframerate(sample_rate)
            wav_file.writeframes(b''.join(frames))
        
        print(f"✅ Test audio file created: {filename}")
        print(f"Duration: {duration} seconds")
        print(f"Sample rate: {sample_rate} Hz")
        return True
        
    except Exception as e:
        print(f"❌ Failed to create test audio file: {e}")
        return False

if __name__ == "__main__":
    filename = sys.argv[1] if len(sys.argv) > 1 else "test_audio.wav"
    create_test_wav(filename) 