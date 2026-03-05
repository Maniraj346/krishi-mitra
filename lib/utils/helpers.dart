import 'package:flutter/material.dart';
import 'constants.dart';

class Helpers {
  static String getMonthName(int month, String languageCode) {
    if (month < 1 || month > 12) return '';
    
    switch (languageCode) {
      case 'hi':
        return AppConstants.monthsHi[month - 1];
      case 'mr':
        return AppConstants.monthsMr[month - 1];
      default:
        return AppConstants.months[month - 1];
    }
  }
  
  static void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
  
  static void showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
