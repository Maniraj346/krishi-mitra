import 'package:hive_flutter/hive_flutter.dart';
import '../models/crop_model.dart';
import '../models/disease_model.dart';
import '../models/user_model.dart';

class DatabaseService {
  static Future<void> initialize() async {
    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(CropAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(DiseaseAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(UserAdapter());
    }

    // Open boxes
    await Hive.openBox('crops');
    await Hive.openBox('diseases');
    await Hive.openBox<User>('users');
    await Hive.openBox('settings');
    await Hive.openBox('queries');
    await Hive.openBox('advisories');
    await Hive.openBox('weather');
    await Hive.openBox('market_prices');
  }

  static Future<void> clearAllData() async {
    await Hive.box('crops').clear();
    await Hive.box('diseases').clear();
    await Hive.box<User>('users').clear();
    await Hive.box('settings').clear();
    await Hive.box('queries').clear();
    await Hive.box('advisories').clear();
    await Hive.box('weather').clear();
    await Hive.box('market_prices').clear();
  }
}
