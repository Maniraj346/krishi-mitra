import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/crop_model.dart';
import '../data/crops_data.dart';

class CropProvider with ChangeNotifier {
  List<Crop> _crops = [];
  List<Crop> _filteredCrops = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<Crop> get crops => _filteredCrops.isEmpty && _searchQuery.isEmpty 
      ? _crops 
      : _filteredCrops;
  
  List<String> get categories => [
    'All',
    'Cereal',
    'Pulse',
    'Vegetable',
    'Fruit',
    'Cash Crop',
    'Spice',
  ];

  CropProvider() {
    _loadCrops();
  }

  Future<void> _loadCrops() async {
    try {
      final box = await Hive.openBox('crops');
      
      // If box is empty, load initial data
      if (box.isEmpty) {
        for (var cropData in cropsData) {
          final crop = Crop.fromJson(cropData);
          await box.put(crop.id, crop.toJson());
        }
      }

      // Load crops from Hive
      _crops = box.values.map((json) => Crop.fromJson(Map<String, dynamic>.from(json))).toList();
      _filteredCrops = _crops;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading crops: $e');
    }
  }

  void searchCrops(String query) {
    _searchQuery = query.toLowerCase();
    _filterCrops();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _filterCrops();
  }

  void _filterCrops() {
    _filteredCrops = _crops.where((crop) {
      final matchesSearch = _searchQuery.isEmpty ||
          crop.name.toLowerCase().contains(_searchQuery) ||
          crop.nameHi.contains(_searchQuery) ||
          crop.nameMr.contains(_searchQuery);

      final matchesCategory = _selectedCategory == 'All' ||
          crop.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
    notifyListeners();
  }

  Crop? getCropById(int id) {
    try {
      return _crops.firstWhere((crop) => crop.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Crop> getCropsByIds(List<String> cropNames) {
    return _crops.where((crop) => cropNames.contains(crop.name)).toList();
  }
}
