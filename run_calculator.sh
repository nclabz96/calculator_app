#!/bin/bash

echo "🧮 Calculator App Launcher"
echo "=========================="

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first."
    exit 1
fi

# Check if we're in the right directory
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ Please run this script from the calculator_app directory"
    exit 1
fi

echo "📱 Available devices:"
flutter devices

echo ""
echo "🚀 Choose platform to run:"
echo "1) Web (Chrome) - Fastest for testing"
echo "2) Linux Desktop"
echo "3) Android (if emulator available)"
echo "4) Build for production"
echo "5) Exit"

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo "🌐 Starting Calculator App on Web..."
        flutter run -d chrome --web-port=8080
        ;;
    2)
        echo "🖥️  Starting Calculator App on Linux Desktop..."
        flutter run -d linux
        ;;
    3)
        echo "📱 Starting Calculator App on Android..."
        flutter run -d android
        ;;
    4)
        echo "🏗️  Building for production..."
        echo "Choose build target:"
        echo "1) Web"
        echo "2) Android APK"
        echo "3) Linux"
        read -p "Enter build choice (1-3): " build_choice
        
        case $build_choice in
            1)
                flutter build web
                echo "✅ Web build complete! Check build/web directory"
                ;;
            2)
                flutter build apk
                echo "✅ Android APK build complete! Check build/app/outputs/flutter-apk directory"
                ;;
            3)
                flutter build linux
                echo "✅ Linux build complete! Check build/linux directory"
                ;;
            *)
                echo "❌ Invalid choice"
                ;;
        esac
        ;;
    5)
        echo "👋 Goodbye!"
        exit 0
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac 