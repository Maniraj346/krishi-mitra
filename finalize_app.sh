#!/bin/bash

# Create Android Manifest with permissions
cat > android/app/src/main/AndroidManifest.xml << 'EOF'
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.krishimitra.app">
    
    <!-- Permissions -->
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.CAMERA"/>
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
    <uses-permission android:name="android.permission.RECORD_AUDIO"/>
    
    <application
        android:label="Krishi Mitra"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            <meta-data
              android:name="io.flutter.embedding.android.NormalTheme"
              android:resource="@style/NormalTheme"
              />
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>
</manifest>
EOF

# Create iOS Info.plist permissions
mkdir -p ios/Runner
cat > ios/Runner/Info.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>CFBundleDevelopmentRegion</key>
	<string>$(DEVELOPMENT_LANGUAGE)</string>
	<key>CFBundleDisplayName</key>
	<string>Krishi Mitra</string>
	<key>CFBundleExecutable</key>
	<string>$(EXECUTABLE_NAME)</string>
	<key>CFBundleIdentifier</key>
	<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
	<key>CFBundleInfoDictionaryVersion</key>
	<string>6.0</string>
	<key>CFBundleName</key>
	<string>krishi_mitra</string>
	<key>CFBundlePackageType</key>
	<string>APPL</string>
	<key>CFBundleShortVersionString</key>
	<string>$(FLUTTER_BUILD_NAME)</string>
	<key>CFBundleSignature</key>
	<string>????</string>
	<key>CFBundleVersion</key>
	<string>$(FLUTTER_BUILD_NUMBER)</string>
	<key>LSRequiresIPhoneOS</key>
	<true/>
	<key>NSCameraUsageDescription</key>
	<string>Camera is needed to detect crop diseases</string>
	<key>NSMicrophoneUsageDescription</key>
	<string>Microphone is needed for voice input</string>
	<key>NSLocationWhenInUseUsageDescription</key>
	<string>Location is needed for weather forecasts</string>
	<key>NSPhotoLibraryUsageDescription</key>
	<string>Photo library access is needed to select images</string>
	<key>UILaunchStoryboardName</key>
	<string>LaunchScreen</string>
	<key>UIMainStoryboardFile</key>
	<string>Main</string>
	<key>UISupportedInterfaceOrientations</key>
	<array>
		<string>UIInterfaceOrientationPortrait</string>
	</array>
</dict>
</plist>
EOF

# Create placeholder image assets
mkdir -p assets/images/crops
echo "Placeholder for crop images" > assets/images/crops/README.txt

# Create fonts directory (Google Fonts handles this automatically via pubspec)
mkdir -p assets/fonts
echo "Fonts will be downloaded automatically via google_fonts package" > assets/fonts/README.txt

# Create comprehensive README
cat > README.md << 'EOF'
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
EOF

# Create analysis_options.yaml for linting
cat > analysis_options.yaml << 'EOF'
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    prefer_const_constructors: true
    prefer_const_literals_to_create_immutables: true
    avoid_print: false
EOF

echo "✅ App finalized successfully!"
echo ""
echo "Next steps:"
echo "1. cd krishi_mitra"
echo "2. flutter pub get"
echo "3. flutter run"

