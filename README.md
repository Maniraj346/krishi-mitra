# Krishi Mitra (कृषि मित्र) - Agriculture Advisory App

An AI-powered, offline-first agriculture advisory mobile application for regional farmers in Maharashtra, India.

## Features

✅ **Splash Screen** - Animated app intro (2 seconds)
✅ **Multi-language Support** - English, Hindi (हिंदी), Marathi (मराठी)
✅ **First-Time Setup** - Language selection → Registration → Login
✅ **Offline-First Architecture** - Works 100% without internet
✅ **Crop Database** - 10+ Maharashtra regional crops with complete information
✅ **Disease Detection** - Camera-based identification (Coming Soon)
✅ **Voice Interface** - Speech-to-text and text-to-speech (Coming Soon)
✅ **Smart Water Advisory** - AI-powered irrigation scheduling (Coming Soon)
✅ **Weather Integration** - 7-day forecast (Coming Soon)
✅ **Market Prices** - Government API integration (Coming Soon)
✅ **Crop Calendar** - Personalized schedules (Coming Soon)
✅ **Settings** - Language change, theme (light/dark), logout

## Prerequisites

- Flutter SDK 3.0.0 or higher
- Android Studio / VS Code with Flutter extensions
- Android device/emulator or iOS device/simulator

## Installation & Setup

### Step 1: Install Flutter SDK

If you haven't installed Flutter yet, follow the official guide:
https://docs.flutter.dev/get-started/install

Verify installation:
```bash
flutter doctor
```

### Step 2: Clone/Navigate to Project

```bash
cd krishi_mitra
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

This will download all required packages from pubspec.yaml

### Step 4: Run the App

**On Android:**
```bash
flutter run
```

**On iOS (macOS only):**
```bash
flutter run
```

**On Web:**
```bash
flutter run -d chrome
```

## Project Structure

```
krishi_mitra/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── app.dart                  # Main app widget
│   ├── models/                   # Data models (Crop, Disease, User, etc.)
│   ├── screens/                  # UI screens
│   │   ├── splash_screen.dart
│   │   ├── language_selection_screen.dart
│   │   ├── registration_screen.dart
│   │   ├── login_screen.dart
│   │   ├── home_screen.dart
│   │   ├── crop_library_screen.dart
│   │   ├── crop_detail_screen.dart
│   │   └── settings_screen.dart
│   ├── providers/                # State management
│   │   ├── language_provider.dart
│   │   ├── auth_provider.dart
│   │   ├── theme_provider.dart
│   │   └── crop_provider.dart
│   ├── services/                 # Business logic
│   │   └── database_service.dart
│   ├── l10n/                     # Localization/translations
│   │   └── app_localizations.dart
│   ├── data/                     # Static data
│   │   └── crops_data.dart
│   └── utils/                    # Helper functions
│       ├── constants.dart
│       └── helpers.dart
├── assets/                       # Images, fonts, etc.
├── android/                      # Android-specific files
├── ios/                          # iOS-specific files
└── pubspec.yaml                  # Dependencies

```

## First Run Experience

1. **Splash Screen** (2 seconds)
   - Shows "Krishi Mitra" with animation

2. **Language Selection**
   - Choose from English, Hindi, or Marathi
   - Can be changed later in Settings

3. **Registration**
   - Enter name, phone, village, district, state
   - Creates local account (stored in Hive database)

4. **Home Screen**
   - Quick actions for all features
   - Bottom navigation bar
   - Access to Crops, Disease Detection, Weather, Settings

## Building for Release

### Android APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Play Store)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (macOS only)

```bash
flutter build ios --release
```

## Database

The app uses **Hive** (local NoSQL database) for offline storage:

- **crops** - All crop information
- **diseases** - Disease database
- **users** - User accounts
- **settings** - App settings

Data is stored locally on the device and persists between app restarts.

## Adding More Crops

Edit `lib/data/crops_data.dart` and add new crop objects:

```dart
{
  'id': 11,
  'name': 'Your Crop',
  'nameHi': 'हिंदी में नाम',
  'nameMr': 'मराठीत नाव',
  // ... other fields
}
```

## Troubleshooting

### Issue: "Hive adapter not registered"
**Solution:** Run the app once, then restart. Adapters are registered on first run.

### Issue: "Package not found"
**Solution:** Run `flutter pub get` again

### Issue: "Build failed"
**Solution:** 
1. Run `flutter clean`
2. Run `flutter pub get`
3. Run `flutter run`

### Issue: "No connected devices"
**Solution:** 
- For Android: Enable USB debugging on your phone
- For iOS: Connect iPhone and trust computer
- For emulator: Start emulator first, then run app

## Tech Stack

- **Framework:** Flutter 3.0+
- **State Management:** Provider
- **Local Database:** Hive
- **UI:** Material Design 3
- **Fonts:** Google Fonts (Poppins, Noto Sans)
- **Animations:** Lottie (optional)
- **Languages:** Dart

## Contributing

This is a hackathon project for Pune Agriculture College. Contributions welcome!

## License

MIT License

## Contact

For questions or issues, please create an issue in the repository.

---

**Made with ❤️ for Farmers of Maharashtra**
