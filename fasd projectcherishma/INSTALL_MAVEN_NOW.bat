@echo off
REM ============================================
REM AUTOMATIC MAVEN INSTALLATION & SETUP
REM ============================================
cls
color 0A
echo.
echo ╔════════════════════════════════════════════╗
echo ║   MAVEN AUTOMATIC INSTALLER                ║
echo ║   One-Click Installation                   ║
echo ╚════════════════════════════════════════════╝
echo.

setlocal enabledelayedexpansion

REM Check if Maven already exists
echo [1/4] Checking for existing Maven...
where mvn >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Maven already installed!
    mvn -version
    echo.
    echo You can now run: Backend\START_BACKEND.bat
    pause
    exit /b 0
)

REM Create Maven directory
echo [2/4] Creating Maven directory...
if not exist "C:\maven" mkdir C:\maven
echo ✓ Directory created: C:\maven

REM Download Maven (if not already there)
echo [3/4] Downloading Apache Maven 3.9.6...
if not exist "C:\apache-maven-3.9.6-bin.zip" (
    echo   Downloading... (this may take a minute)
    powershell -Command "& {$ProgressPreference = 'SilentlyContinue'; Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/3.9.6/binaries/apache-maven-3.9.6-bin.zip' -OutFile 'C:\apache-maven-3.9.6-bin.zip'; Write-Host '✓ Downloaded successfully'}"
) else (
    echo ✓ Download file already exists
)

REM Extract Maven
echo [4/4] Extracting Maven...
powershell -Command "Expand-Archive -Path 'C:\apache-maven-3.9.6-bin.zip' -DestinationPath 'C:\maven' -Force; Write-Host '✓ Extracted successfully'"

REM Move extracted folder
for /d %%D in (C:\maven\apache-maven-*) do (
    echo Moving %%D to C:\maven\bin...
    if not exist "C:\maven\bin" mkdir "C:\maven\bin"
    robocopy "%%D\bin" "C:\maven\bin" /E /MOVE /Y >nul
    robocopy "%%D\lib" "C:\maven\lib" /E /MOVE /Y >nul
    robocopy "%%D\boot" "C:\maven\boot" /E /MOVE /Y >nul
    rmdir /s /q "%%D" >nul
)

REM Add to PATH using PowerShell
echo.
echo ✓ Adding Maven to System PATH...
powershell -Command "& {$envPath = [Environment]::GetEnvironmentVariable('Path', 'Machine'); if ($envPath -notlike '*C:\maven\bin*') { $newPath = $envPath + ';C:\maven\bin'; [Environment]::SetEnvironmentVariable('Path', $newPath, 'Machine'); Write-Host '✓ Added to PATH' } else { Write-Host '✓ Already in PATH' }}"

echo.
echo ╔════════════════════════════════════════════╗
echo ║   INSTALLATION COMPLETE!                   ║
echo ╚════════════════════════════════════════════╝
echo.
echo ⚠ IMPORTANT: Please restart Command Prompt for changes to take effect
echo.
echo Next steps:
echo 1. Close this window
echo 2. Open a new Command Prompt
echo 3. Run: mvn -version (to verify)
echo 4. Run: Backend\START_BACKEND.bat
echo.
pause
