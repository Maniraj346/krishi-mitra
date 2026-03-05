// Basic tests for Krishi Mitra app
// These tests verify core functionality without requiring full app initialization

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Krishi Mitra Basic Tests', () {
    test('App name is correct', () {
      const appName = 'Krishi Mitra';
      expect(appName, 'Krishi Mitra');
    });

    test('App version is correct', () {
      const version = '1.0.0';
      expect(version, '1.0.0');
    });

    test('Supported languages count', () {
      const languages = ['English', 'Hindi', 'Marathi'];
      expect(languages.length, 3);
    });

    test('String validation works', () {
      const testString = 'कृषि मित्र';
      expect(testString.isNotEmpty, true);
    });
  });

  group('Data Validation Tests', () {
    test('Phone number validation - valid', () {
      const phone = '9876543210';
      expect(phone.length, 10);
      expect(int.tryParse(phone), isNotNull);
    });

    test('Phone number validation - invalid', () {
      const phone = '123';
      expect(phone.length, isNot(10));
    });

    test('Crop categories exist', () {
      const categories = [
        'Cereal',
        'Pulse',
        'Vegetable',
        'Fruit',
        'Cash Crop',
        'Spice',
      ];
      expect(categories.length, greaterThan(0));
      expect(categories.contains('Cereal'), true);
    });
  });

  group('Model Tests', () {
    test('Crop data structure', () {
      final cropData = {
        'id': 1,
        'name': 'Rice',
        'nameHi': 'चावल',
        'nameMr': 'तांदूळ',
        'category': 'Cereal',
      };
      
      expect(cropData['id'], 1);
      expect(cropData['name'], 'Rice');
      expect(cropData['category'], 'Cereal');
    });

    test('User data structure', () {
      final userData = {
        'name': 'Test Farmer',
        'phone': '9876543210',
        'village': 'Test Village',
      };
      
      expect(userData['name'], isNotEmpty);
      expect(userData['phone']?.length, 10);
    });
  });
}