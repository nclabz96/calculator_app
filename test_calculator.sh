#!/bin/bash

echo "🧮 Calculator App Testing Script"
echo "================================="

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    exit 1
fi

# Check Flutter version
echo "📱 Flutter version:"
flutter --version

echo ""
echo "🔍 Available devices:"
flutter devices

echo ""
echo "🚀 Starting Calculator App..."

# Try to run on web first (fastest)
echo "🌐 Attempting to run on web..."
if flutter run -d chrome --web-port=8080; then
    echo "✅ Calculator app is running on web at http://localhost:8080"
else
    echo "❌ Failed to run on web, trying Linux desktop..."
    
    # Try Linux desktop
    if flutter run -d linux; then
        echo "✅ Calculator app is running on Linux desktop"
    else
        echo "❌ Failed to run on Linux desktop"
        echo ""
        echo "💡 Troubleshooting tips:"
        echo "1. Run 'flutter doctor' to check for issues"
        echo "2. Make sure you're in the calculator_app directory"
        echo "3. Try 'flutter clean' and 'flutter pub get'"
    fi
fi 