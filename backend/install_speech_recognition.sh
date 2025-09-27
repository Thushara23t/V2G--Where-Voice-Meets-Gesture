#!/bin/bash

echo "========================================"
echo "V2G Interface Speech Recognition Setup"
echo "========================================"
echo

echo "1. Installing Node.js dependencies..."
npm install

echo
echo "2. Checking Python installation..."
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please install Python 3.7+ first"
    echo "Ubuntu/Debian: sudo apt install python3 python3-pip"
    echo "macOS: brew install python3"
    exit 1
fi

echo
echo "3. Checking system dependencies..."
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "Detected Linux system"
    echo "Installing system dependencies..."
    sudo apt update
    sudo apt install -y python3-dev python3-pip portaudio19-dev ffmpeg
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Detected macOS system"
    echo "Installing system dependencies..."
    if ! command -v brew &> /dev/null; then
        echo "Homebrew not found. Please install it first: https://brew.sh"
        exit 1
    fi
    brew install portaudio ffmpeg
fi

echo
echo "4. Installing Python packages..."
pip3 install -r requirements.txt

echo
echo "5. Testing speech recognition setup..."
if python3 -c "import speech_recognition; import pydub; print('✓ Speech recognition libraries installed successfully')" 2>/dev/null; then
    echo
    echo "========================================"
    echo "✓ Installation completed successfully!"
    echo "========================================"
    echo
    echo "You can now start the server with: npm start"
    echo "Test the setup at: http://localhost:5000/api/speech-to-text/test"
else
    echo
    echo "========================================"
    echo "✗ Installation failed"
    echo "========================================"
    echo "Please check the error messages above and try manual installation"
    exit 1
fi 