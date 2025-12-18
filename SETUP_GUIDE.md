# UbiQ Entertainment Flutter App - Setup Guide

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (>=3.10.4) - [Install Flutter](https://flutter.dev/docs/get-started/install)
- **Dart SDK** (>=3.10.4) - Comes with Flutter
- **Android Studio** or **VS Code** with Flutter extensions
- **Xcode** (for iOS development on macOS)
- **Git**

## 🚀 Quick Start

### Step 1: Install Flutter Dependencies

```bash
cd ubiq_ent_flutter
flutter pub get
```

### Step 2: Generate Required Code

The app uses code generation for JSON serialization. Run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This will generate:
- `*.g.dart` files for JSON serialization
- Injectable dependency injection code

### Step 3: Configure API Endpoint

Open `lib/core/constants/api_constants.dart` and update the base URL:

```dart
static const String baseUrl = 'https://your-api-url.com';
```

Replace with your actual Laravel backend URL.

### Step 4: Run the App

```bash
# Run on connected device/emulator
flutter run

# Run on specific device
flutter devices  # List available devices
flutter run -d <device-id>

# Run in release mode
flutter run --release
```

## 🔧 Configuration

### 1. Android Configuration

#### Update Package Name (Optional)
Edit `android/app/build.gradle`:
```gradle
defaultConfig {
    applicationId "com.ubiqent.ubiq_ent_flutter"
    // ...
}
```

#### Add Internet Permission
Already configured in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### 2. iOS Configuration

#### Update Bundle Identifier (Optional)
Open `ios/Runner.xcworkspace` in Xcode and update the Bundle Identifier.

#### Add Required Permissions
Edit `ios/Runner/Info.plist`:
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to set profile pictures</string>
<key>NSCameraUsageDescription</key>
<string>We need access to your camera to take profile pictures</string>
```

### 3. Social Authentication Setup

#### Google Sign-In

**Android:**
1. Get your SHA-1 fingerprint:
   ```bash
   keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
   ```
2. Add to Firebase Console
3. Download `google-services.json` to `android/app/`

**iOS:**
1. Add GoogleService-Info.plist to `ios/Runner/`
2. Update `ios/Runner/Info.plist`:
   ```xml
   <key>CFBundleURLTypes</key>
   <array>
       <dict>
           <key>CFBundleURLSchemes</key>
           <array>
               <string>YOUR_REVERSED_CLIENT_ID</string>
           </array>
       </dict>
   </array>
   ```

#### Facebook Login

1. Create Facebook App at [developers.facebook.com](https://developers.facebook.com)
2. Add Facebook App ID to:
   - `android/app/src/main/res/values/strings.xml`
   - `ios/Runner/Info.plist`

#### Apple Sign-In (iOS only)

1. Enable "Sign in with Apple" capability in Xcode
2. No additional configuration needed

## 🎨 Assets Setup

### Add App Icons

Place your app icons in:
- `android/app/src/main/res/mipmap-*/ic_launcher.png`
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

Or use Flutter Launcher Icons package:
```yaml
# pubspec.yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icons/app_icon.png"
```

Then run:
```bash
flutter pub run flutter_launcher_icons
```

### Add Splash Screen

Use Flutter Native Splash package:
```yaml
dev_dependencies:
  flutter_native_splash: ^2.3.5

flutter_native_splash:
  color: "#141414"
  image: assets/images/splash_logo.png
  android: true
  ios: true
```

Then run:
```bash
flutter pub run flutter_native_splash:create
```

## 🔐 Environment Variables

For sensitive data, create a `.env` file (not committed to git):

```env
API_BASE_URL=https://api.ubiq-ent.com
GOOGLE_CLIENT_ID=your_google_client_id
FACEBOOK_APP_ID=your_facebook_app_id
```

Use `flutter_dotenv` package to load these values.

## 📱 Building for Production

### Android

#### Generate Keystore
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

#### Configure Signing
Create `android/key.properties`:
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path-to-keystore>
```

#### Build Release APK
```bash
flutter build apk --release
```

#### Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

### iOS

1. Open `ios/Runner.xcworkspace` in Xcode
2. Select your team in Signing & Capabilities
3. Archive the app (Product > Archive)
4. Upload to App Store Connect

Or via command line:
```bash
flutter build ios --release
```

## 🧪 Testing

### Run Tests
```bash
# All tests
flutter test

# With coverage
flutter test --coverage

# Specific test file
flutter test test/blocs/auth_bloc_test.dart
```

### Integration Tests
```bash
flutter drive --target=test_driver/app.dart
```

## 🐛 Troubleshooting

### Common Issues

**1. Build Runner Conflicts**
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

**2. Gradle Build Fails**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

**3. iOS Pod Install Issues**
```bash
cd ios
pod deintegrate
pod install
cd ..
```

**4. Cache Issues**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📊 Performance Optimization

### Enable Obfuscation (Release builds)
```bash
flutter build apk --release --obfuscate --split-debug-info=build/app/outputs/symbols
```

### Analyze App Size
```bash
flutter build apk --analyze-size
flutter build appbundle --analyze-size
```

### Profile Performance
```bash
flutter run --profile
```

## 🔄 Continuous Integration

### GitHub Actions Example

Create `.github/workflows/flutter.yml`:
```yaml
name: Flutter CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.10.4'
      - run: flutter pub get
      - run: flutter pub run build_runner build --delete-conflicting-outputs
      - run: flutter test
      - run: flutter build apk --release
```

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## 💡 Tips

1. **Hot Reload**: Press `r` in terminal while app is running
2. **Hot Restart**: Press `R` in terminal
3. **DevTools**: Run `flutter pub global activate devtools` then `flutter pub global run devtools`
4. **Analyze Code**: Run `flutter analyze` to check for issues
5. **Format Code**: Run `dart format .` to format all Dart files

## 🆘 Getting Help

- Check [Flutter Issues](https://github.com/flutter/flutter/issues)
- Visit [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
- Join [Flutter Community](https://flutter.dev/community)

---

**Happy Coding! 🚀**
