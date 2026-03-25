@echo off
REM E-Commerce Application Quick Start - Windows
REM This script starts both Backend and Frontend

cls
echo.
echo ============================================
echo   E-Commerce Application Quick Start
echo ============================================
echo.
echo This script will start:
echo   1. MySQL Server (if installed)
echo   2. Spring Boot Backend (Port 8080)
echo   3. React Frontend (Port 3000)
echo.

REM Check if MySQL is running
echo Checking MySQL Server...
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I /N "mysqld.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo MySQL is already running
) else (
    echo Starting MySQL...
    net start MySQL80
    echo MySQL started successfully
)

echo.
echo ============================================
echo Starting Backend (Spring Boot)...
echo ============================================
echo.

set "MVN_CMD=mvn"
if exist "C:\Users\saira\.maven\maven-3.9.14\bin\mvn.cmd" set "MVN_CMD=C:\Users\saira\.maven\maven-3.9.14\bin\mvn.cmd"

cd Backend
start cmd /k "%MVN_CMD% spring-boot:run"

echo Waiting for Backend to start...
timeout /t 5

echo.
echo ============================================
echo Starting Frontend (React)...
echo ============================================
echo.

cd ..\Frontend
start cmd /k "npm install && npm run dev"

echo.
echo ============================================
echo Services Starting Up!
echo ============================================
echo.
echo Backend: http://localhost:8080/api
echo Frontend: http://localhost:3000
echo.
echo Press any key to exit...
pause
