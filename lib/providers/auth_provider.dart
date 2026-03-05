import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isAuthenticated = false;

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;

  AuthProvider() {
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    
    if (userId != null) {
      final box = await Hive.openBox<User>('users');
      _currentUser = box.get(userId);
      _isAuthenticated = _currentUser != null;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String name,
    required String phone,
    String? email,
    required String village,
    required String district,
    required String state,
    required String preferredLanguage,
    double? latitude,
    double? longitude,
    List<String>? crops,
  }) async {
    try {
      final uuid = const Uuid();
      final user = User(
        id: uuid.v4(),
        name: name,
        phone: phone,
        email: email,
        village: village,
        district: district,
        state: state,
        preferredLanguage: preferredLanguage,
        latitude: latitude,
        longitude: longitude,
        crops: crops ?? [],
        createdAt: DateTime.now(),
      );

      final box = await Hive.openBox<User>('users');
      await box.put(user.id, user);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', user.id);
      await prefs.setBool('isFirstTime', false);

      _currentUser = user;
      _isAuthenticated = true;
      notifyListeners();

      return true;
    } catch (e) {
      debugPrint('Registration error: $e');
      return false;
    }
  }

  Future<bool> login(String phone) async {
    try {
      final box = await Hive.openBox<User>('users');
      
      // Find user by phone
      for (var key in box.keys) {
        final user = box.get(key);
        if (user?.phone == phone) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('userId', user!.id);

          _currentUser = user;
          _isAuthenticated = true;
          notifyListeners();
          return true;
        }
      }
      return false;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  Future<void> updateUserCrops(List<String> crops) async {
    if (_currentUser != null) {
      final updatedUser = User(
        id: _currentUser!.id,
        name: _currentUser!.name,
        phone: _currentUser!.phone,
        email: _currentUser!.email,
        village: _currentUser!.village,
        district: _currentUser!.district,
        state: _currentUser!.state,
        preferredLanguage: _currentUser!.preferredLanguage,
        latitude: _currentUser!.latitude,
        longitude: _currentUser!.longitude,
        crops: crops,
        createdAt: _currentUser!.createdAt,
      );

      final box = await Hive.openBox<User>('users');
      await box.put(updatedUser.id, updatedUser);
      
      _currentUser = updatedUser;
      notifyListeners();
    }
  }
}
