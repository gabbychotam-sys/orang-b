@echo off
REM ============================================================================
REM OrangeBright Build Script for Windows
REM ============================================================================

echo =========================================
echo OrangeBright Watch Face Builder
echo Target: fenix 8 Solar 51mm
echo =========================================
echo.

REM Check if monkeyc is in PATH
where monkeyc >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: monkeyc compiler not found in PATH
    echo.
    echo Please install Connect IQ SDK and add to PATH:
    echo   Add C:\Garmin\ConnectIQ\SDK\bin to System PATH
    echo.
    echo SDK Download: https://developer.garmin.com/connect-iq/sdk/
    pause
    exit /b 1
)

REM Display SDK version
echo SDK Found:
monkeyc --version
echo.

REM Check if required files exist
echo Checking project files...
if not exist "manifest.xml" (
    echo ERROR: Missing file: manifest.xml
    pause
    exit /b 1
)
echo   OK: manifest.xml

if not exist "monkey.jungle" (
    echo ERROR: Missing file: monkey.jungle
    pause
    exit /b 1
)
echo   OK: monkey.jungle

if not exist "developer_key.pem" (
    echo ERROR: Missing file: developer_key.pem
    pause
    exit /b 1
)
echo   OK: developer_key.pem

if not exist "source\OrangeBrightApp.mc" (
    echo ERROR: Missing file: source\OrangeBrightApp.mc
    pause
    exit /b 1
)
echo   OK: source\OrangeBrightApp.mc

if not exist "source\OrangeBrightView.mc" (
    echo ERROR: Missing file: source\OrangeBrightView.mc
    pause
    exit /b 1
)
echo   OK: source\OrangeBrightView.mc
echo.

REM Create build directory if it doesn't exist
if not exist "build" mkdir build
echo OK: Build directory ready
echo.

REM Build the application
echo Building application...
echo Command: monkeyc -f monkey.jungle -o build\OrangeBright.prg -d fenix8solar51mm -y developer_key.pem
echo.

monkeyc -f monkey.jungle -o build\OrangeBright.prg -d fenix8solar51mm -y developer_key.pem -w

if %ERRORLEVEL% EQU 0 (
    if exist "build\OrangeBright.prg" (
        echo.
        echo =========================================
        echo BUILD SUCCESSFUL!
        echo =========================================
        echo.
        echo Output file: build\OrangeBright.prg
        dir build\OrangeBright.prg
        echo.
        echo Next steps:
        echo   1. Connect your fenix 8 Solar 51mm to computer
        echo   2. Open Garmin Express
        echo   3. Install watch face from build\OrangeBright.prg
        echo   4. Sync to watch
        echo.
    ) else (
        echo.
        echo BUILD WARNING: Completed but output file not found
        pause
        exit /b 1
    )
) else (
    echo.
    echo =========================================
    echo BUILD FAILED
    echo =========================================
    echo.
    echo Common issues:
    echo   1. Device ID 'fenix8solar51mm' not in SDK
    echo      Solution: Update to SDK 7.4.1 or later
    echo      Or try: fenix7xpro or fenix6xpro
    echo.
    echo   2. Invalid resource files
    echo      Solution: Check all files in resources\ directory
    echo.
    echo   3. Syntax errors in source code
    echo      Solution: Review error messages above
    echo.
    echo For detailed help, see BUILD_INSTRUCTIONS.txt
    pause
    exit /b 1
)

pause
