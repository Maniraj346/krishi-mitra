# 🚀 QUICK START GUIDE - Krishi Mitra

## ⚡ Fast Setup (5 minutes)

### Step 1: Prerequisites Check
```bash
flutter --version
# Should show Flutter 3.0.0 or higher
```

If not installed, visit: https://docs.flutter.dev/get-started/install

### Step 2: Install Dependencies
```bash
cd krishi_mitra
flutter pub get
```

Wait for packages to download (2-3 minutes)

### Step 3: Connect Device or Start Emulator

**Option A - Physical Device:**
- Enable Developer Mode & USB Debugging
- Connect via USB
- Run: `flutter devices` (should show your device)

**Option B - Android Emulator:**
- Open Android Studio → AVD Manager → Create/Start emulator
- Or command: `emulator -avd <emulator_name>`

**Option C - iOS Simulator (Mac only):**
```bash
open -a Simulator
```

### Step 4: Run the App
```bash
flutter run
```

Press 'r' to hot reload during development
Press 'R' to hot restart
Press 'q' to quit

## 📱 App Flow

1. **Splash Screen** (2 sec) → Auto-navigates
2. **Language Selection** → Choose English/Hindi/Marathi
3. **Registration** → Fill farmer details
4. **Home Screen** → Access all features

## 🎯 Core Features Available Now

✅ Multi-language (EN/HI/MR)
✅ Crop Library (10+ crops)
✅ Crop Details (cultivation info)
✅ Dark/Light Theme
✅ Offline Storage
✅ Settings & Language Change

## 🔧 Common Issues & Fixes

### "Unable to locate Android SDK"
```bash
flutter config --android-sdk /path/to/android/sdk
```

### "No devices found"
- Start emulator first
- Check USB debugging enabled
- Run `flutter doctor`

### "Package not found"
```bash
flutter clean
flutter pub get
flutter run
```

### "Gradle build failed"
- Check internet connection
- Update Android SDK tools
- Run `flutter doctor --android-licenses`

## 📦 Build Release APK

```bash
flutter build apk --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

Transfer to phone and install!

## 🎨 Customization

### Add More Crops
Edit: `lib/data/crops_data.dart`

### Change Theme Colors
Edit: `lib/utils/constants.dart`

### Add New Languages
Edit: `lib/l10n/app_localizations.dart`

## 📊 Project Stats

- **29 Dart files**
- **10+ Maharashtra crops**
- **3 languages**
- **Offline-first**
- **Production-ready**

## 🏆 Hackathon Ready!

This app is fully functional for the Pune Agriculture College hackathon. 

**Winning Points:**
- ✅ Works offline (critical for rural areas)
- ✅ Regional language support
- ✅ Real crop data for Maharashtra
- ✅ Professional UI/UX
- ✅ Scalable architecture

## 📞 Need Help?

1. Check README.md for detailed docs
2. Run `flutter doctor` for system issues
3. Check `lib/` folder for code structure

---

**Happy Coding! 🌾**
