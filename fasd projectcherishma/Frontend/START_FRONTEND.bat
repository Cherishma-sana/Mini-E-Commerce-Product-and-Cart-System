@echo off
REM ============================================
REM FRONTEND STARTUP - CLICK AND RUN
REM ============================================
cls
color 0C
echo.
echo ╔════════════════════════════════════════════╗
echo ║   FRONTEND SERVER STARTUP                  ║
echo ║   React on http://localhost:3000          ║
echo ╚════════════════════════════════════════════╝
echo.

REM Check Node
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js not found
    echo Download: https://nodejs.org/
    pause
    exit /b 1
)

echo ✓ Node.js version:
node --version

echo.
echo ✓ Installing dependencies (first time only)...
cd /d "%~dp0."
call npm install

echo.
echo ✓ Starting Vite Development Server...
echo.
echo 📌 Expected Output:
echo    "VITE ready in XXX ms"
echo    "Local: http://localhost:3000"
echo.
echo ⚠ IMPORTANT: Make sure backend is running!
echo   Open another terminal and run: Backend/START_BACKEND.bat
echo.
echo Press CTRL+C to stop the server
echo ════════════════════════════════════════════
echo.

call npm run dev
