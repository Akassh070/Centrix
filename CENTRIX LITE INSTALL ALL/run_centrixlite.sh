#!/bin/bash

# Script to run CentrixLite on Mac using Wine
# Make sure Wine is installed first: brew install --cask wine-stable

echo "=========================================="
echo "CentrixLite Launcher for Mac"
echo "=========================================="
echo ""

# Check if Wine is installed
if ! command -v wine &> /dev/null; then
    echo "❌ Wine is not installed!"
    echo ""
    echo "Please install Wine first by running:"
    echo "  brew install --cask wine-stable"
    echo ""
    echo "You'll need to enter your Mac password."
    echo ""
    exit 1
fi

echo "✅ Wine found!"
echo ""

# Navigate to application directory
APP_DIR="/Users/akashyadav/Downloads/CENTRIX LITE INSTALL ALL/DATA/Install Folder/CentrixLite"
EXE_FILE="$APP_DIR/CentrixLite.exe"

# Check if executable exists
if [ ! -f "$EXE_FILE" ]; then
    echo "❌ CentrixLite.exe not found at: $EXE_FILE"
    exit 1
fi

echo "✅ Application found: $EXE_FILE"
echo ""
echo "Attempting to launch CentrixLite..."
echo "Note: This may take a moment and may have compatibility issues."
echo ""

# Change to application directory
cd "$APP_DIR"

# Try to run with Wine
wine CentrixLite.exe

# Check exit status
if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Application exited successfully"
else
    echo ""
    echo "⚠️  Application may have encountered errors"
    echo ""
    echo "Common issues:"
    echo "  - Missing DLL files"
    echo "  - Database (.mdb) access issues"
    echo "  - Missing Windows dependencies"
    echo ""
    echo "Recommendation: Use a Windows Virtual Machine for better compatibility"
fi

