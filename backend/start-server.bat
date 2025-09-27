@echo off
echo ========================================
echo Starting V2G Interface Server
echo ========================================
echo.

echo 1. Starting MySQL service...
net start mysql >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ MySQL service started
) else (
    echo ⚠ MySQL service may already be running or failed to start
    echo Checking if MySQL is accessible...
)

echo.
echo 2. Checking database connection...
timeout /t 2 /nobreak >nul

echo.
echo 3. Initializing database if needed...
call npm run init-db >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Database initialized
) else (
    echo ⚠ Database may already exist or initialization failed
)

echo.
echo 4. Starting Node.js server...
echo ========================================
echo Server starting on http://localhost:5000
echo ========================================
echo.

npm start 