# 📦 DEPLOYMENT GUIDE

## For Hackathon Demo

### Option 1: Direct APK Distribution (Fastest)

```bash
# Build release APK
flutter build apk --release

# APK location
build/app/outputs/flutter-apk/app-release.apk
```

**Share APK via:**
- Google Drive
- Email
- USB transfer
- ADB install: `adb install app-release.apk`

### Option 2: Google Play Store (Official)

1. **Build App Bundle**
   ```bash
   flutter build appbundle --release
   ```

2. **Create Play Console Account** ($25 one-time fee)
   - https://play.google.com/console

3. **Upload AAB**
   - Location: `build/app/outputs/bundle/release/app-release.aab`
   - Fill app details, screenshots, description
   - Submit for review (2-7 days)

### Option 3: Web Deployment (Free)

```bash
# Build for web
flutter build web

# Deploy to free hosting
# Firebase Hosting / Netlify / Vercel
```

## Database Setup

**No setup needed!** 
- Hive creates database automatically on first run
- Data stored locally on device
- Crops auto-loaded from `crops_data.dart`

## Testing Before Demo

1. **Test offline mode:**
   - Enable airplane mode
   - All features should work

2. **Test language switching:**
   - Try all 3 languages
   - Check text displays correctly

3. **Test data persistence:**
   - Register user
   - Close app
   - Reopen - data should persist

## Demo Presentation Tips

1. **Start with problem statement**
   - Poor connectivity in rural areas
   - Language barriers
   - Lack of localized info

2. **Show unique features**
   - Offline capability (main differentiator!)
   - Voice interface potential
   - Regional crop focus

3. **Live demo flow**
   - Splash → Language → Registration → Home
   - Browse crops → View details
   - Change language in settings
   - Show theme toggle

4. **Technical highlights**
   - Flutter (cross-platform)
   - Hive (offline database)
   - Provider (state management)
   - Multilingual architecture

## Scaling Plan (Post-Hackathon)

1. **Phase 1:** Add remaining features
   - Disease detection ML model
   - Voice interface
   - Weather API integration

2. **Phase 2:** Expand data
   - 100+ crops
   - 200+ diseases
   - Video tutorials

3. **Phase 3:** Community features
   - Farmer forum
   - Expert Q&A
   - Government schemes

## Cost Analysis

- **Development:** ₹0 (DIY)
- **Deployment:** ₹0 (APK distribution)
- **Play Store:** $25 one-time (optional)
- **API costs:** ₹0 (free tiers)
- **Hosting:** ₹0 (free tier)

**Total: FREE for hackathon!**

---

**Good luck! 🏆**
