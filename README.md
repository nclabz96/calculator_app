# Calculator App

A beautiful, cross-platform calculator application built with Flutter that supports basic arithmetic operations with a modern Material Design 3 UI.

## Features

- **Basic Operations**: Addition (+), Subtraction (-), Multiplication (×), Division (÷)
- **Additional Functions**: Clear (C), Delete (⌫), Toggle Sign (±), Decimal point (.)
- **Modern UI**: Material Design 3 with responsive layout
- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **Error Handling**: Division by zero protection
- **Responsive Design**: Adapts to different screen sizes

## Screenshots

The app features a clean, intuitive interface with:
- Large display showing current number and operation history
- Color-coded buttons for different operations
- Responsive grid layout that works on all screen sizes

## Getting Started

### Prerequisites

- Flutter SDK (3.32.8 or higher)
- Dart SDK (3.8.1 or higher)
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone or download this project
2. Navigate to the project directory:
   ```bash
   cd calculator_app
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```

### Running the App

#### Web (Recommended for quick testing)
```bash
flutter run -d chrome
```

#### Linux Desktop
```bash
flutter run -d linux
```

#### Android
```bash
# Start an Android emulator first, then:
flutter run -d android
```

#### iOS (macOS only)
```bash
flutter run -d ios
```

## Development

### Project Structure

- `lib/main.dart` - Main application entry point and calculator logic
- `android/` - Android-specific configurations
- `ios/` - iOS-specific configurations
- `web/` - Web-specific configurations
- `linux/` - Linux-specific configurations

### Key Components

- `CalculatorApp` - Main app widget with theme configuration
- `CalculatorScreen` - Main calculator screen with state management
- Button building system with consistent styling
- State management for calculator operations

### Adding New Features

The app is designed to be easily extensible. You can add:
- Scientific calculator functions
- History of calculations
- Different themes (dark mode)
- Unit conversions
- Memory functions

## Testing

### Web Testing
The web version is the fastest way to test the app:
1. Run `flutter run -d chrome`
2. The app will open in your browser
3. Test all calculator functions

### Mobile Testing
For Android testing:
1. Install Android Studio
2. Set up Android SDK and AVD (Android Virtual Device)
3. Run `flutter run -d android`

## Building for Production

### Web Build
```bash
flutter build web
```

### Android APK
```bash
flutter build apk
```

### iOS App
```bash
flutter build ios
```

## Troubleshooting

### Common Issues

1. **Flutter not found**: Install Flutter SDK and add to PATH
2. **No devices found**: Check if emulators are running or devices are connected
3. **Build errors**: Run `flutter doctor` to diagnose issues

### Flutter Doctor
Run this command to check your Flutter installation:
```bash
flutter doctor
```

## Contributing

Feel free to contribute to this project by:
- Adding new features
- Improving the UI/UX
- Fixing bugs
- Adding tests

## License

This project is open source and available under the MIT License.

## Support

For issues or questions, please check:
- Flutter documentation: https://docs.flutter.dev/
- Flutter community: https://flutter.dev/community
