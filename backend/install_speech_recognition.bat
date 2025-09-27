@echo off
echo ========================================
echo V2G Interface Speech Recognition Setup
echo ========================================
echo.

echo 1. Installing Node.js dependencies...
call npm install

echo.
echo 2. Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.7+ from https://python.org
    pause
    exit /b 1
)

echo.
echo 3. Installing Python packages...
pip install -r requirements.txt

echo.
echo 4. Installing PyAudio for Windows...
pip install pipwin
pipwin install pyaudio

echo.
echo 5. Testing speech recognition setup...
python -c "import speech_recognition; import pydub; print('✓ Speech recognition libraries installed successfully')"

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo ✓ Installation completed successfully!
    echo ========================================
    echo.
    echo You can now start the server with: npm start
    echo Test the setup at: http://localhost:5000/api/speech-to-text/test
) else (
    echo.
    echo ========================================
    echo ✗ Installation failed
    echo ========================================
    echo Please check the error messages above and try manual installation
)

echo.
pause 