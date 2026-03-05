# 💾 DATABASE GUIDE - Krishi Mitra

## Database Technology: Hive

**Why Hive?**
- ⚡ Fast (5x faster than SQLite)
- 📦 Lightweight (no native dependencies)
- 🔌 100% offline
- 🎯 Type-safe with adapters
- 🚀 Zero configuration

## Database Structure

### Boxes (Tables)

```
┌─────────────────┬──────────────┬────────────┐
│ Box Name        │ Type         │ Purpose    │
├─────────────────┼──────────────┼────────────┤
│ crops           │ JSON         │ Crop data  │
│ diseases        │ JSON         │ Diseases   │
│ users           │ User model   │ Accounts   │
│ settings        │ JSON         │ App config │
│ queries         │ JSON         │ User Q&A   │
│ advisories      │ JSON         │ Advisories │
│ weather         │ JSON         │ Cached     │
│ market_prices   │ JSON         │ Cached     │
└─────────────────┴──────────────┴────────────┘
```

## Data Storage Location

**Android:** `/data/data/com.krishimitra.app/app_flutter/`

**iOS:** `Library/Application Support/`

**View on Android:**
```bash
# Using ADB
adb shell
run-as com.krishimitra.app
cd app_flutter
ls
```

## Initialization Flow

```dart
// main.dart
await Hive.initFlutter();
await DatabaseService.initialize();
```

**What happens:**
1. Registers type adapters (Crop, Disease, User)
2. Opens all boxes
3. Loads initial data if boxes empty
4. Ready to use!

## Data Seeding

On first run, app auto-loads:
- ✅ 10 Maharashtra crops
- ✅ User preferences structure
- ✅ Settings defaults

**Add more crops:**
Edit `lib/data/crops_data.dart`

```dart
{
  'id': 11,
  'name': 'Mango',
  'nameHi': 'आम',
  'nameMr': 'आंबा',
  // ... add fields
}
```

Restart app → Data auto-loads!

## CRUD Operations

### Create
```dart
final box = await Hive.openBox('crops');
await box.put(crop.id, crop.toJson());
```

### Read
```dart
final box = await Hive.openBox('crops');
final cropJson = box.get(cropId);
final crop = Crop.fromJson(cropJson);
```

### Update
```dart
await box.put(cropId, updatedCrop.toJson());
```

### Delete
```dart
await box.delete(cropId);
```

## Provider Integration

CropProvider automatically:
1. Loads all crops on init
2. Caches in memory
3. Provides to entire app
4. Updates UI reactively

**Usage:**
```dart
final cropProvider = Provider.of<CropProvider>(context);
final crops = cropProvider.crops;
```

## Data Migration

If you update the data model:

1. **Increment typeId:**
   ```dart
   @HiveType(typeId: 3) // was 2
   ```

2. **Clear old data:**
   ```dart
   await Hive.box('crops').clear();
   ```

3. **Restart app** → New data loads

## Performance Tips

✅ **DO:**
- Use `lazy` boxes for large data
- Index frequently queried fields
- Batch writes when possible
- Close boxes when not needed

❌ **DON'T:**
- Store large images in Hive (use files)
- Keep too many boxes open
- Write on UI thread for large data

## Backup & Export

```dart
// Export all data
final allCrops = Hive.box('crops').values;
final json = jsonEncode(allCrops);
// Save to file
```

## Debugging

**View data in debug mode:**
```dart
debugPrint('Crops count: ${Hive.box('crops').length}');
debugPrint('First crop: ${Hive.box('crops').getAt(0)}');
```

**Clear all data (reset app):**
```dart
await DatabaseService.clearAllData();
```

## Current Data Stats

- **Crops:** 10 (Rice, Cotton, Sugarcane, etc.)
- **User capacity:** Unlimited
- **Offline:** 100%
- **Size:** < 1 MB

## Expandability

Easy to add:
- ✅ More crops (just add to crops_data.dart)
- ✅ Disease database
- ✅ Video metadata
- ✅ Soil test results
- ✅ Market price history

## FAQs

**Q: How much data can Hive store?**
A: Practically unlimited (limited by device storage)

**Q: Does data sync across devices?**
A: No, purely local. Can add Firebase Sync later.

**Q: What if device is reset?**
A: Data is lost (local only). Can add cloud backup.

**Q: How to view database file?**
A: Use Hive Viewer package or export to JSON

---

**Database is ready! Just run the app. 🎯**
