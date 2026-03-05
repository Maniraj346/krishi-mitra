import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Krishi Mitra';
  static const String appVersion = '1.0.0';
  
  // Colors
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color lightGreen = Color(0xFF66BB6A);
  static const Color darkGreen = Color(0xFF1B5E20);
  
  // API Keys (if needed)
  static const String weatherApiKey = '';  // Add your API key
  
  // Database
  static const String cropBox = 'crops';
  static const String diseaseBox = 'diseases';
  static const String userBox = 'users';
  static const String settingsBox = 'settings';
  
  // Months
  static const List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  
  static const List<String> monthsHi = [
    'जनवरी', 'फरवरी', 'मार्च', 'अप्रैल', 'मई', 'जून',
    'जुलाई', 'अगस्त', 'सितंबर', 'अक्टूबर', 'नवंबर', 'दिसंबर'
  ];
  
  static const List<String> monthsMr = [
    'जानेवारी', 'फेब्रुवारी', 'मार्च', 'एप्रिल', 'मे', 'जून',
    'जुलै', 'ऑगस्ट', 'सप्टेंबर', 'ऑक्टोबर', 'नोव्हेंबर', 'डिसेंबर'
  ];
}
