@echo off
REM ============================================
REM BACKEND STARTUP - CLICK AND RUN
REM ============================================
cls
color 0B
echo.
echo ╔════════════════════════════════════════════╗
echo ║   BACKEND SERVER STARTUP                   ║
echo ║   Spring Boot on http://localhost:8080    ║
echo ╚════════════════════════════════════════════╝
echo.

REM Check Maven
set "MVN_CMD=mvn"
if exist "C:\Users\saira\.maven\maven-3.9.14\bin\mvn.cmd" set "MVN_CMD=C:\Users\saira\.maven\maven-3.9.14\bin\mvn.cmd"

%MVN_CMD% -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Maven not found in PATH
    echo Please install Maven first
    echo Download: https://maven.apache.org/download.cgi
    pause
    exit /b 1
)

REM Check Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Java not found
    echo Please install Java 17 or higher
    pause
    exit /b 1
)

REM Ensure MySQL is running
echo Starting MySQL (if not running)...
net start MySQL80 >nul 2>&1
set "MYSQL_CMD=mysql"
if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" set "MYSQL_CMD=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

REM Setup Database
echo Setting up database...
cd /d "%~dp0..\..\Backend\src\main\resources" >nul 2>&1
if exist database.sql (
    "%MYSQL_CMD%" -u root -pSairaj@8406 < database.sql >nul 2>&1
)

echo.
echo ✓ Starting Spring Boot Backend Server...
echo.
echo 📌 Expected Output:
echo    "Started EcommerceApplication in X.X seconds"
echo.
echo ✓ Database Credentials:
echo    Host: localhost:3306
echo    User: root
echo    Pass: Sairaj@8406
echo    DB: ecommerce_db
echo.
echo ✓ API Available at: http://localhost:8080/api
echo    - Products: http://localhost:8080/api/products
echo    - Cart: http://localhost:8080/api/cart
echo.
echo Press CTRL+C to stop the server
echo ════════════════════════════════════════════
echo.

cd /d "%~dp0.."
%MVN_CMD% spring-boot:run
