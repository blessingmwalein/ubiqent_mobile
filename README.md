# UbiQ Entertainment - Flutter Application

A comprehensive streaming entertainment platform built with Flutter, featuring Netflix-like UI/UX and complete video streaming capabilities.

## 🎯 Features

### Authentication & User Management
- ✅ Email/Password Login & Registration
- ✅ Social Login (Google, Facebook, Apple)
- ✅ Password Reset & Recovery
- ✅ Secure Token Management
- ✅ User Profile Management

### Multi-Profile System
- ✅ Multiple profiles per account
- ✅ Kids profiles with content filtering
- ✅ PIN protection for profiles
- ✅ Profile avatars and customization
- ✅ Profile-specific watch history

### Content Discovery
- ✅ Home screen with hero carousel
- ✅ Featured content
- ✅ Trending content
- ✅ Personalized recommendations
- ✅ Continue watching
- ✅ Recently added
- ✅ New releases
- ✅ Most viewed
- ✅ Browse by category/genre
- ✅ Search functionality

### Video Streaming
- 🔄 HLS (HTTP Live Streaming) support
- 🔄 Multiple quality options
- 🔄 Adaptive bitrate streaming
- 🔄 Resume playback
- 🔄 Subtitle support
- 🔄 Progress tracking

### User Interactions
- 🔄 Favorites/Watchlist
- 🔄 Watch history
- 🔄 Continue watching
- 🔄 Progress tracking

### Subscription Management
- 🔄 Multiple subscription packages
- 🔄 Payment processing
- 🔄 Subscription status tracking

## 🏗️ Architecture

This app follows **Clean Architecture** principles with **BLoC** state management pattern:

```
lib/
├── core/                    # Core utilities and configurations
│   ├── constants/          # API endpoints, storage keys, app constants
│   ├── errors/             # Exception and failure handling
│   ├── network/            # Dio client, network info
│   └── theme/              # App theme, colors, text styles
├── data/                    # Data layer
│   ├── models/             # Data models with JSON serialization
│   ├── data_sources/       # Remote and local data sources
│   │   ├── remote/         # API calls
│   │   └── local/          # Local storage (cache, secure storage)
│   └── repositories/       # Repository implementations
├── presentation/            # Presentation layer
│   ├── blocs/              # BLoC state management
│   │   ├── auth/           # Authentication BLoC
│   │   ├── profile/        # Profile management BLoC
│   │   ├── content/        # Content browsing BLoC
│   │   └── home/           # Home screen BLoC
│   ├── screens/            # UI screens
│   │   ├── splash/         # Splash screen
│   │   ├── auth/           # Login, Register screens
│   │   ├── profile/        # Profile selection, management
│   │   └── home/           # Home screen
│   └── widgets/            # Reusable widgets
│       ├── content/        # Content cards, rows, carousel
│       └── navigation/     # Bottom navigation bar
├── injection_container.dart # Dependency injection setup
├── app.dart                # App configuration
└── main.dart               # App entry point
```

## 📦 Key Dependencies

```yaml
# State Management
flutter_bloc: ^8.1.3
equatable: ^2.0.5

# Networking
dio: ^5.4.0
retrofit: ^4.0.3

# Local Storage
shared_preferences: ^2.2.2
flutter_secure_storage: ^9.0.0
hive: ^2.2.3

# Video Player
video_player: ^2.8.1
chewie: ^1.7.4

# Image Handling
cached_network_image: ^3.3.0

# Authentication
google_sign_in: ^6.1.6
sign_in_with_apple: ^5.0.0
flutter_facebook_auth: ^6.0.3

# UI Components
carousel_slider: ^4.2.1
shimmer: ^3.0.0
lottie: ^2.7.0

# Utilities
get_it: ^7.6.4
injectable: ^2.3.2
dartz: ^0.10.1
connectivity_plus: ^5.0.2

# Navigation
go_router: ^12.1.3
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.10.4)
- Dart SDK (>=3.10.4)
- Android Studio / VS Code
- Xcode (for iOS development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ubiq_ent_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (JSON serialization, etc.)**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Configure API endpoint**
   
   Update the base URL in `lib/core/constants/api_constants.dart`:
   ```dart
   static const String baseUrl = 'https://your-api-url.com';
   ```

5. **Run the app**
   ```bash
   # Development
   flutter run

   # Release
   flutter run --release
   ```

## 🔧 Configuration

### API Configuration

Update API endpoints in `lib/core/constants/api_constants.dart`

### Social Authentication

#### Google Sign-In
1. Add your Google Client ID in Android and iOS configurations
2. Follow: https://pub.dev/packages/google_sign_in

#### Facebook Login
1. Add Facebook App ID in configurations
2. Follow: https://pub.dev/packages/flutter_facebook_auth

#### Apple Sign-In
1. Enable Sign in with Apple in Xcode
2. Follow: https://pub.dev/packages/sign_in_with_apple

## 📱 Build Commands

### Android
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS
```bash
# Debug
flutter build ios --debug

# Release
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/auth_bloc_test.dart
```

## 📊 Project Status

### ✅ Completed
- Core architecture setup
- Data models with JSON serialization
- Network layer with Dio
- Error handling
- Auth BLoC (Login, Register, Logout)
- Profile BLoC (CRUD, Switch)
- Content BLoC (Browse, Search)
- Home BLoC (Featured, Trending, etc.)
- Theme configuration (Dark/Light)
- Dependency injection
- Splash screen
- Login/Register screens
- Profile selection screen
- Home screen with content sections
- Hero carousel
- Content cards and rows
- Bottom navigation

### 🔄 In Progress
- Video player implementation
- Search screen
- Content detail screen
- Favorites functionality
- Watch history
- Subscription management
- Settings screens

### 📋 Upcoming
- Offline caching
- Push notifications
- Analytics integration
- Performance optimization
- Unit and widget tests

## 🎨 Design System

### Colors
- Primary: `#E50914` (Netflix Red)
- Background Dark: `#141414`
- Surface Dark: `#1F1F1F`
- Text Primary: `#FFFFFF`
- Text Secondary: `#B3B3B3`

### Typography
- Display: 57px, 45px, 36px
- Headline: 32px, 28px, 24px
- Title: 22px, 16px, 14px
- Body: 16px, 14px, 12px

## 🔐 Security

- Secure token storage using `flutter_secure_storage`
- PIN protection for profiles (SHA-256 hashing)
- Token auto-refresh mechanism
- Secure API communication

## 📄 License

This project is licensed under the MIT License.

## 👥 Contributors

- Your Team

## 📞 Support

For support, email support@ubiq-ent.com or open an issue in the repository.

---

**Built with ❤️ using Flutter**
