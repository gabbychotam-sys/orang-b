@echo off
setlocal EnableDelayedExpansion

echo =========================================
echo OrangeBright Watch Face Builder
echo Target: fenix 8 Solar 51mm
echo =========================================
echo.

REM Check common SDK locations
set SDK_FOUND=0
set MONKEYC_PATH=

REM Check if monkeyc is in PATH first
where monkeyc >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    set SDK_FOUND=1
    set MONKEYC_PATH=monkeyc
    echo [OK] Found monkeyc in PATH
    goto :build
)

echo [INFO] monkeyc not in PATH, checking common locations...
echo.

REM Common SDK installation paths
set "PATHS[0]=C:\Garmin\ConnectIQ\bin\monkeyc.bat"
set "PATHS[1]=C:\Program Files\Garmin\ConnectIQ\bin\monkeyc.bat"
set "PATHS[2]=C:\Program Files (x86)\Garmin\ConnectIQ\bin\monkeyc.bat"
set "PATHS[3]=%USERPROFILE%\Garmin\ConnectIQ\bin\monkeyc.bat"
set "PATHS[4]=%LOCALAPPDATA%\Garmin\ConnectIQ\bin\monkeyc.bat"

REM Check each path
for /L %%i in (0,1,4) do (
    if exist "!PATHS[%%i]!" (
        set SDK_FOUND=1
        set MONKEYC_PATH=!PATHS[%%i]!
        echo [OK] Found SDK at: !PATHS[%%i]!
        goto :build
    )
)

REM If not found, ask user
if %SDK_FOUND% EQU 0 (
    echo [ERROR] Could not find Connect IQ SDK!
    echo.
    echo Please provide the full path to monkeyc.bat
    echo Example: C:\Garmin\ConnectIQ\bin\monkeyc.bat
    echo.
    set /p MONKEYC_PATH="Enter path to monkeyc.bat: "
    
    if exist "!MONKEYC_PATH!" (
        set SDK_FOUND=1
        echo [OK] Using: !MONKEYC_PATH!
    ) else (
        echo [ERROR] File not found: !MONKEYC_PATH!
        echo.
        echo Please install Connect IQ SDK from:
        echo https://developer.garmin.com/connect-iq/sdk/
        echo.
        pause
        exit /b 1
    )
)

:build
echo.
echo Using monkeyc: %MONKEYC_PATH%
echo.

REM Check if developer_key.pem exists
if not exist "developer_key.pem" (
    echo [ERROR] Missing developer_key.pem!
    echo.
    echo Please get your developer key from:
    echo https://developer.garmin.com/
    echo.
    echo Save it as: developer_key.pem
    echo.
    pause
    exit /b 1
)

REM Create build directory
if not exist "build" mkdir build
echo [OK] Build directory ready
echo.

REM Build the application
echo Building application...
echo Command: "%MONKEYC_PATH%" -f monkey.jungle -o build\OrangeBright.prg -d fenix8solar51mm -y developer_key.pem -w
echo.

"%MONKEYC_PATH%" -f monkey.jungle -o build\OrangeBright.prg -d fenix8solar51mm -y developer_key.pem -w

if %ERRORLEVEL% EQU 0 (
    if exist "build\OrangeBright.prg" (
        echo.
        echo =========================================
        echo       BUILD SUCCESSFUL!
        echo =========================================
        echo.
        echo Output file: build\OrangeBright.prg
        for %%A in (build\OrangeBright.prg) do echo File size: %%~zA bytes
        echo.
        echo Next steps:
        echo   1. Connect your fenix 8 Solar 51mm to computer
        echo   2. Copy build\OrangeBright.prg to GARMIN\APPS folder
        echo   3. Disconnect watch and restart
        echo   4. Select OrangeBright from watch faces
        echo.
    ) else (
        echo [ERROR] Build completed but output file not found
        pause
        exit /b 1
    )
) else (
    echo.
    echo =========================================
    echo       BUILD FAILED
    echo =========================================
    echo.
    echo Common issues:
    echo   1. Device ID 'fenix8solar51mm' not in SDK
    echo      Solution: Update to SDK 7.4.1 or later
    echo.
    echo   2. Invalid developer_key.pem
    echo      Solution: Get valid key from developer.garmin.com
    echo.
    echo   3. Syntax errors in source code
    echo      Check error messages above
    echo.
    pause
    exit /b 1
)

pause
