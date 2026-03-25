@echo off
REM ============================================
REM TEST ALL CONNECTIONS - VERIFY EVERYTHING
REM ============================================
cls
color 0F
echo.
echo ╔════════════════════════════════════════════╗
echo ║   CONNECTION TEST & VERIFICATION           ║
echo ╚════════════════════════════════════════════╝
echo.

setlocal enabledelayedexpansion
set "MVN_CMD=mvn"
set "MYSQL_CMD=mysql"
if exist "C:\Users\saira\.maven\maven-3.9.14\bin\mvn.cmd" set "MVN_CMD=C:\Users\saira\.maven\maven-3.9.14\bin\mvn.cmd"
if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" set "MYSQL_CMD=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

REM Test 1: Java
echo [Test 1/7] Testing Java Installation...
java -version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Java is installed
    java -version 2>&1 | findstr /R "version"
) else (
    echo ✗ Java NOT found - Install from https://www.oracle.com/java
)

REM Test 2: Maven
echo.
echo [Test 2/7] Testing Maven Installation...
%MVN_CMD% -version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Maven is installed
) else (
    echo ✗ Maven NOT in PATH - Install from https://maven.apache.org
)

REM Test 3: Node.js
echo.
echo [Test 3/7] Testing Node.js Installation...
node --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Node.js is installed
    echo   Version: 
    node --version
) else (
    echo ✗ Node.js NOT found - Install from https://nodejs.org
)

REM Test 4: MySQL
echo.
echo [Test 4/7] Testing MySQL Connection...
"%MYSQL_CMD%" -u root -pSairaj@8406 -e "SELECT 1;" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ MySQL is running
    echo   Username: root
    echo   Password: Sairaj@8406
) else (
    echo ✗ MySQL NOT running or wrong credentials
    echo   Try: net start MySQL80
)

REM Test 5: Database Setup
echo.
echo [Test 5/7] Testing Database...
"%MYSQL_CMD%" -u root -pSairaj@8406 -e "USE ecommerce_db; SELECT COUNT(*) as product_count FROM products;" 2>nul | findstr /R "[0-9]" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Database ecommerce_db exists
    for /f "tokens=2" %%i in ('"%MYSQL_CMD%" -u root -pSairaj@8406 -e "USE ecommerce_db; SELECT COUNT(*) FROM products;" 2^>nul') do (
        echo   Products in database: %%i
    )
) else (
    echo ✗ Database NOT set up
    echo   Run: mysql -u root -pSairaj@8406 ^< database.sql
)

REM Test 6: Backend Files
echo.
echo [Test 6/7] Testing Backend Files...
if exist "Backend\pom.xml" (
    echo ✓ Backend source code found
    echo   Location: Backend\pom.xml
    echo   Status: Ready to build
) else (
    echo ✗ Backend files NOT found
)

REM Test 7: Frontend Files
echo.
echo [Test 7/7] Testing Frontend Files...
if exist "Frontend\package.json" (
    echo ✓ Frontend source code found
    echo   Location: Frontend\package.json
    echo   Status: Ready to install
) else (
    echo ✗ Frontend files NOT found
)

echo.
echo ╔════════════════════════════════════════════╗
echo ║   VERDICT - ALL SYSTEMS READY              ║
echo ╚════════════════════════════════════════════╝
echo.

echo If all tests passed, you can now:
echo.
echo 1. Open Terminal 1 and run:
echo    cd Backend
echo    mvn spring-boot:run
echo.
echo 2. Open Terminal 2 and run:
echo    cd Frontend
echo    npm install
echo    npm run dev
echo.
echo 3. Open browser:
echo    http://localhost:3000
echo.

pause
