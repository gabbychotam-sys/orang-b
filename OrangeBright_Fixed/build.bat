@echo off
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
    echo Please install Connect IQ SDK and add to PATH
    echo SDK Download: https://developer.garmin.com/connect-iq/sdk/
    echo.
    pause
    exit /b 1
)

echo SDK Found:
monkeyc --version
echo.

REM Create build directory
if not exist "build" mkdir build
echo Build directory ready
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
        echo.
        echo Next steps:
        echo   1. Connect your fenix 8 Solar 51mm to computer
        echo   2. Copy build\OrangeBright.prg to GARMIN\APPS folder on watch
        echo   3. Disconnect watch and restart
        echo   4. Select OrangeBright from watch faces
        echo.
    ) else (
        echo Build completed but output file not found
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
    echo.
    echo   2. Check error messages above for details
    echo.
    pause
    exit /b 1
)

pause
