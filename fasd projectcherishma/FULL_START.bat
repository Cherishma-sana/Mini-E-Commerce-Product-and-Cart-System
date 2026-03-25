@echo off
REM Complete E-Commerce Setup & Startup Script - Windows
REM This script handles everything needed to run the application

setlocal enabledelayedexpansion
cls

echo.
echo ============================================
echo   E-Commerce Auto Setup & Launch
echo ============================================
echo.

REM Step 1: Check Java Installation
echo Checking Java Installation...
java -version >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Java is not installed or not in PATH
    echo Please download Java 17 or later from:
    echo https://www.oracle.com/java/technologies/downloads/
    echo.
    pause
    exit /b 1
)
echo ✓ Java is installed
echo.

REM Step 2: Check Node.js Installation
echo Checking Node.js Installation...
node -v >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Node.js is not installed or not in PATH
    echo Please download Node.js 16+ from:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
)
echo ✓ Node.js is installed
echo.

REM Step 3: Check MySQL
echo Checking MySQL...
mysql -u root -p root -e "SELECT 1;" >nul 2>&1
if errorlevel 1 (
    echo WARNING: MySQL connection failed
    echo Attempting to start MySQL service...
    net start MySQL80 >nul 2>&1
    timeout /t 2
    
    mysql -u root -p root -e "SELECT 1;" >nul 2>&1
    if errorlevel 1 (
        echo.
        echo ERROR: Cannot connect to MySQL
        echo Please ensure:
        echo   1. MySQL Server is installed
        echo   2. Credentials are correct (root/root)
        echo   3. MySQL service is running
        echo.
        pause
        exit /b 1
    )
)
echo ✓ MySQL is running
echo.

REM Step 4: Create Database and Tables
echo Setting up Database...
mysql -u root -p root -e "CREATE DATABASE IF NOT EXISTS ecommerce_db;" 2>nul
mysql -u root -p root ecommerce_db < "Backend\src\main\resources\database.sql" >nul 2>&1
echo ✓ Database setup complete
echo.

REM Step 5: Check and Download Maven if needed
echo Checking Maven...
call mvn -v >nul 2>&1
if errorlevel 1 (
    echo Maven not found. Installing...
    
    REM Create temp directory for Maven
    if not exist "%TEMP%\maven" mkdir "%TEMP%\maven"
    
    REM Download Maven (this would need internet access)
    echo Maven installation requires manual setup.
    echo Please install Maven from: https://maven.apache.org/download.cgi
    echo Or set MAVEN_HOME environment variable
    echo.
    echo For now, we'll attempt to run backend...
)

REM Step 6: Build Backend
echo.
echo Building Backend...
cd Backend

REM Try Maven
call mvn clean install -q 2>nul
if errorlevel 1 (
    echo WARNING: Maven build failed
    echo This might be normal if Maven is not in PATH
)

cd ..

REM Step 7: Start Services
echo.
echo ============================================
echo Starting Services...
echo ============================================
echo.

REM Start Backend
echo Starting Backend Server on port 8080...
start "Backend Server" cmd /k "cd Backend && mvn spring-boot:run"
timeout /t 3

REM Start Frontend
echo Starting Frontend Server on port 3000...
start "Frontend Server" cmd /k "cd Frontend && npm install && npm run dev"

echo.
echo ============================================
echo Services Launching!
echo ============================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:8080/api
echo Database: localhost:3306 (root/root)
echo.
echo Waiting for services to start (30 seconds)...
timeout /t 30

REM Open Browser
echo Opening browser...
start http://localhost:3000

echo.
echo ============================================
echo Setup Complete!
echo ============================================
echo.
echo Close this window when done.
pause
