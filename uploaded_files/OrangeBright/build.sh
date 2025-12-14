#!/bin/bash
################################################################################
# OrangeBright Build Script for Linux/Mac
################################################################################

echo "========================================="
echo "OrangeBright Watch Face Builder"
echo "Target: fenix 8 Solar 51mm"
echo "========================================="
echo ""

# Check if monkeyc is in PATH
if ! command -v monkeyc &> /dev/null; then
    echo "❌ ERROR: monkeyc compiler not found in PATH"
    echo ""
    echo "Please install Connect IQ SDK and add to PATH:"
    echo "  export PATH=/path/to/connectiq-sdk/bin:\$PATH"
    echo ""
    echo "SDK Download: https://developer.garmin.com/connect-iq/sdk/"
    exit 1
fi

# Display SDK version
echo "✓ SDK Found:"
monkeyc --version
echo ""

# Check if required files exist
echo "Checking project files..."
FILES=("manifest.xml" "monkey.jungle" "developer_key.pem" "source/OrangeBrightApp.mc" "source/OrangeBrightView.mc")
for file in "${FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ Missing file: $file"
        exit 1
    fi
    echo "  ✓ $file"
done
echo ""

# Create build directory if it doesn't exist
mkdir -p build
echo "✓ Build directory ready"
echo ""

# Build the application
echo "Building application..."
echo "Command: monkeyc -f monkey.jungle -o build/OrangeBright.prg -d fenix8solar51mm -y developer_key.pem"
echo ""

monkeyc -f monkey.jungle -o build/OrangeBright.prg -d fenix8solar51mm -y developer_key.pem -w

BUILD_STATUS=$?

echo ""
if [ $BUILD_STATUS -eq 0 ]; then
    if [ -f "build/OrangeBright.prg" ]; then
        FILE_SIZE=$(ls -lh build/OrangeBright.prg | awk '{print $5}')
        echo "========================================="
        echo "✅ BUILD SUCCESSFUL!"
        echo "========================================="
        echo ""
        echo "Output file: build/OrangeBright.prg"
        echo "File size:   $FILE_SIZE"
        echo ""
        echo "Next steps:"
        echo "  1. Connect your fenix 8 Solar 51mm to computer"
        echo "  2. Open Garmin Express"
        echo "  3. Install watch face from build/OrangeBright.prg"
        echo "  4. Sync to watch"
        echo ""
    else
        echo "⚠️  Build completed but output file not found"
        exit 1
    fi
else
    echo "========================================="
    echo "❌ BUILD FAILED"
    echo "========================================="
    echo ""
    echo "Common issues:"
    echo "  1. Device ID 'fenix8solar51mm' not in SDK"
    echo "     Solution: Update to SDK 7.4.1 or later"
    echo "     Or try: fenix7xpro or fenix6xpro"
    echo ""
    echo "  2. Invalid resource files"
    echo "     Solution: Check all files in resources/ directory"
    echo ""
    echo "  3. Syntax errors in source code"
    echo "     Solution: Review error messages above"
    echo ""
    echo "For detailed help, see BUILD_INSTRUCTIONS.txt"
    exit 1
fi
