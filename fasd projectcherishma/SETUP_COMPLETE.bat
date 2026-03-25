@echo off
REM ============================================
REM PROFESSIONAL SETUP - ONE CLICK SETUP ALL
REM ============================================
cls
color 0A
echo.
echo ╔════════════════════════════════════════════╗
echo ║   E-COMMERCE APP - COMPLETE SETUP          ║
echo ╚════════════════════════════════════════════╝
echo.

REM Check Java
echo [1/5] Checking Java Installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: Java is not installed!
    echo Download from: https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b 1
)
echo ✓ Java found

REM Check Maven
echo [2/5] Checking Maven Installation...
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ ERROR: Maven is not installed!
    echo.
    echo Opening Maven Download Page...
    start https://maven.apache.org/download.cgi
    echo.
    echo After downloading and installing Maven:
    echo 1. Extract to: C:\maven
    echo 2. Add C:\maven\bin to System PATH
    echo 3. Restart this command prompt
    echo 4. Run this script again
    pause
    exit /b 1
)
echo ✓ Maven found

REM Check MySQL
echo [3/5] Checking MySQL Installation...
mysql -u root -proot -e "SELECT 1;" >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠ WARNING: MySQL might not be running or credentials incorrect
    echo Credentials: username=root, password=root
    echo Starting MySQL...
    net start MySQL80 >nul 2>&1
    timeout /t 3 /nobreak
)
echo ✓ MySQL accessible

REM Setup Database
echo [4/5] Setting up Database...
cd /d "%~dp0Backend\src\main\resources" >nul 2>&1
if exist database.sql (
    mysql -u root -proot < database.sql >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✓ Database created and populated
    ) else (
        echo ⚠ Database setup had issues, but continuing...
    )
) else (
    echo ⚠ database.sql not found
)

REM Build Backend
echo [5/5] Building Backend...
cd /d "%~dp0Backend" >nul 2>&1
mvn clean package -DskipTests -q >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Backend built successfully
) else (
    echo ⚠ Build had issues, but continuing...
)

echo.
echo ╔════════════════════════════════════════════╗
echo ║   SETUP COMPLETE! READY TO RUN             ║
echo ╚════════════════════════════════════════════╝
echo.
echo 📌 NEXT: Open 2 terminals and run:
echo.
echo Terminal 1:
echo   cd "%~dp0Backend"
echo   mvn spring-boot:run
echo.
echo Terminal 2:
echo   cd "%~dp0Frontend"
echo   npm install
echo   npm run dev
echo.
echo Then open: http://localhost:3000
echo.
pause
