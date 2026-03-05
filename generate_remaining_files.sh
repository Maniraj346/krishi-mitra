#!/bin/bash

# Create crops_data.dart with comprehensive Maharashtra crops
cat > lib/data/crops_data.dart << 'EOF'
final List<Map<String, dynamic>> cropsData = [
  {
    'id': 1,
    'name': 'Rice',
    'nameHi': 'चावल',
    'nameMr': 'तांदूळ',
    'scientificName': 'Oryza sativa',
    'category': 'Cereal',
    'season': 'Kharif',
    'sowingMonth': 6,
    'harvestingMonth': 11,
    'duration': '120-150 days',
    'soilType': 'Clay loam with pH 6.0-7.5',
    'waterRequirement': 'High (1200-1800mm)',
    'temperature': '25-35°C',
    'fertilizers': {
      'nitrogen': '120 kg/ha',
      'phosphorus': '60 kg/ha',
      'potassium': '40 kg/ha',
    },
    'spacing': '20cm x 15cm',
    'yield': '40-50 quintals/ha',
    'diseases': ['Blast', 'Brown Spot', 'Sheath Blight'],
    'pests': ['Stem Borer', 'Leaf Folder', 'Gall Midge'],
    'description': 'Rice is the staple food crop of Maharashtra, primarily grown in the Konkan and Vidarbha regions.',
    'cultivationSteps': [
      'Land Preparation',
      'Seed Treatment',
      'Transplanting',
      'Water Management',
      'Weed Control',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/rice.jpg',
  },
  {
    'id': 2,
    'name': 'Cotton',
    'nameHi': 'कपास',
    'nameMr': 'कापूस',
    'scientificName': 'Gossypium',
    'category': 'Cash Crop',
    'season': 'Kharif',
    'sowingMonth': 6,
    'harvestingMonth': 12,
    'duration': '150-180 days',
    'soilType': 'Black cotton soil with pH 6.5-8.0',
    'waterRequirement': 'Medium (700-1300mm)',
    'temperature': '21-30°C',
    'fertilizers': {
      'nitrogen': '100 kg/ha',
      'phosphorus': '50 kg/ha',
      'potassium': '50 kg/ha',
    },
    'spacing': '90cm x 60cm',
    'yield': '15-20 quintals/ha',
    'diseases': ['Wilt', 'Boll Rot', 'Leaf Curl'],
    'pests': ['Bollworm', 'Aphids', 'Whitefly'],
    'description': 'Cotton is a major cash crop in Vidarbha and Marathwada regions, providing livelihood to millions.',
    'cultivationSteps': [
      'Soil Preparation',
      'Seed Selection and Treatment',
      'Sowing',
      'Irrigation Management',
      'Pest Control',
      'Picking',
    ],
    'imagePath': 'assets/images/crops/cotton.jpg',
  },
  {
    'id': 3,
    'name': 'Sugarcane',
    'nameHi': 'गन्ना',
    'nameMr': 'ऊस',
    'scientificName': 'Saccharum officinarum',
    'category': 'Cash Crop',
    'season': 'Year-round',
    'sowingMonth': 2,
    'harvestingMonth': 12,
    'duration': '12-18 months',
    'soilType': 'Deep, well-drained loamy soil, pH 6.5-7.5',
    'waterRequirement': 'Very High (1500-2500mm)',
    'temperature': '20-35°C',
    'fertilizers': {
      'nitrogen': '250 kg/ha',
      'phosphorus': '115 kg/ha',
      'potassium': '115 kg/ha',
    },
    'spacing': '90cm x 60cm',
    'yield': '800-1200 quintals/ha',
    'diseases': ['Red Rot', 'Smut', 'Wilt'],
    'pests': ['Top Borer', 'Root Borer', 'Whitefly'],
    'description': 'Sugarcane is widely cultivated in western Maharashtra and is crucial for the sugar industry.',
    'cultivationSteps': [
      'Land Preparation',
      'Seed Selection',
      'Planting',
      'Irrigation',
      'Fertilization',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/sugarcane.jpg',
  },
  {
    'id': 4,
    'name': 'Soybean',
    'nameHi': 'सोयाबीन',
    'nameMr': 'सोयाबीन',
    'scientificName': 'Glycine max',
    'category': 'Pulse',
    'season': 'Kharif',
    'sowingMonth': 6,
    'harvestingMonth': 10,
    'duration': '90-110 days',
    'soilType': 'Well-drained loamy soil, pH 6.0-7.5',
    'waterRequirement': 'Medium (450-700mm)',
    'temperature': '20-30°C',
    'fertilizers': {
      'nitrogen': '25 kg/ha',
      'phosphorus': '60 kg/ha',
      'potassium': '40 kg/ha',
    },
    'spacing': '45cm x 5cm',
    'yield': '15-25 quintals/ha',
    'diseases': ['Rust', 'Bacterial Pustule', 'Root Rot'],
    'pests': ['Girdle Beetle', 'Stem Fly', 'Pod Borer'],
    'description': 'Soybean is a major oilseed crop in Maharashtra, particularly in Vidarbha and Marathwada.',
    'cultivationSteps': [
      'Land Preparation',
      'Seed Treatment',
      'Sowing',
      'Weed Management',
      'Pest Control',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/soybean.jpg',
  },
  {
    'id': 5,
    'name': 'Wheat',
    'nameHi': 'गेहूं',
    'nameMr': 'गहू',
    'scientificName': 'Triticum aestivum',
    'category': 'Cereal',
    'season': 'Rabi',
    'sowingMonth': 11,
    'harvestingMonth': 3,
    'duration': '120-150 days',
    'soilType': 'Loamy soil with pH 6.0-7.5',
    'waterRequirement': 'Medium (450-650mm)',
    'temperature': '10-25°C',
    'fertilizers': {
      'nitrogen': '120 kg/ha',
      'phosphorus': '60 kg/ha',
      'potassium': '40 kg/ha',
    },
    'spacing': '20cm row spacing',
    'yield': '40-50 quintals/ha',
    'diseases': ['Rust', 'Smut', 'Blight'],
    'pests': ['Aphids', 'Termites', 'Armyworm'],
    'description': 'Wheat is grown during winter season in Maharashtra, mainly for food consumption.',
    'cultivationSteps': [
      'Soil Preparation',
      'Seed Treatment',
      'Sowing',
      'Irrigation',
      'Fertilization',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/wheat.jpg',
  },
  {
    'id': 6,
    'name': 'Onion',
    'nameHi': 'प्याज',
    'nameMr': 'कांदा',
    'scientificName': 'Allium cepa',
    'category': 'Vegetable',
    'season': 'Rabi',
    'sowingMonth': 11,
    'harvestingMonth': 3,
    'duration': '120-150 days',
    'soilType': 'Well-drained loamy soil, pH 6.0-7.0',
    'waterRequirement': 'Medium (350-550mm)',
    'temperature': '13-24°C',
    'fertilizers': {
      'nitrogen': '100 kg/ha',
      'phosphorus': '50 kg/ha',
      'potassium': '50 kg/ha',
    },
    'spacing': '15cm x 10cm',
    'yield': '250-350 quintals/ha',
    'diseases': ['Purple Blotch', 'Basal Rot', 'Stemphylium Blight'],
    'pests': ['Thrips', 'Onion Maggot', 'Cutworm'],
    'description': 'Maharashtra is the largest onion producing state in India, with Nashik being the major hub.',
    'cultivationSteps': [
      'Nursery Preparation',
      'Transplanting',
      'Irrigation Management',
      'Fertilization',
      'Pest Management',
      'Harvesting and Curing',
    ],
    'imagePath': 'assets/images/crops/onion.jpg',
  },
  {
    'id': 7,
    'name': 'Tomato',
    'nameHi': 'टमाटर',
    'nameMr': 'टोमॅटो',
    'scientificName': 'Solanum lycopersicum',
    'category': 'Vegetable',
    'season': 'Year-round',
    'sowingMonth': 7,
    'harvestingMonth': 11,
    'duration': '90-120 days',
    'soilType': 'Well-drained loamy soil, pH 6.0-7.0',
    'waterRequirement': 'Medium-High (400-600mm)',
    'temperature': '20-25°C',
    'fertilizers': {
      'nitrogen': '120 kg/ha',
      'phosphorus': '80 kg/ha',
      'potassium': '60 kg/ha',
    },
    'spacing': '60cm x 45cm',
    'yield': '400-600 quintals/ha',
    'diseases': ['Early Blight', 'Late Blight', 'Leaf Curl Virus'],
    'pests': ['Fruit Borer', 'Whitefly', 'Aphids'],
    'description': 'Tomato is widely cultivated across Maharashtra for both fresh market and processing.',
    'cultivationSteps': [
      'Nursery Raising',
      'Land Preparation',
      'Transplanting',
      'Staking and Pruning',
      'Irrigation',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/tomato.jpg',
  },
  {
    'id': 8,
    'name': 'Banana',
    'nameHi': 'केला',
    'nameMr': 'केळी',
    'scientificName': 'Musa paradisiaca',
    'category': 'Fruit',
    'season': 'Year-round',
    'sowingMonth': 6,
    'harvestingMonth': 15,
    'duration': '12-15 months',
    'soilType': 'Deep, well-drained loamy soil, pH 6.0-7.5',
    'waterRequirement': 'Very High (1200-2500mm)',
    'temperature': '15-35°C',
    'fertilizers': {
      'nitrogen': '200 kg/ha',
      'phosphorus': '60 kg/ha',
      'potassium': '300 kg/ha',
    },
    'spacing': '1.8m x 1.8m',
    'yield': '400-600 quintals/ha',
    'diseases': ['Panama Wilt', 'Sigatoka Leaf Spot', 'Bunchy Top'],
    'pests': ['Stem Weevil', 'Aphids', 'Thrips'],
    'description': 'Jalgaon district is famous for banana cultivation, producing high-quality fruit.',
    'cultivationSteps': [
      'Sucker Selection',
      'Pit Preparation',
      'Planting',
      'Irrigation and Mulching',
      'Desuckering',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/banana.jpg',
  },
  {
    'id': 9,
    'name': 'Grapes',
    'nameHi': 'अंगूर',
    'nameMr': 'द्राक्षे',
    'scientificName': 'Vitis vinifera',
    'category': 'Fruit',
    'season': 'Year-round',
    'sowingMonth': 12,
    'harvestingMonth': 4,
    'duration': '120-150 days',
    'soilType': 'Deep, well-drained sandy loam, pH 6.5-8.0',
    'waterRequirement': 'High (1000-1200mm)',
    'temperature': '15-35°C',
    'fertilizers': {
      'nitrogen': '200 kg/ha',
      'phosphorus': '100 kg/ha',
      'potassium': '200 kg/ha',
    },
    'spacing': '3m x 3m',
    'yield': '200-400 quintals/ha',
    'diseases': ['Powdery Mildew', 'Downy Mildew', 'Anthracnose'],
    'pests': ['Thrips', 'Mealybug', 'Flea Beetle'],
    'description': 'Nashik is the grape capital of India, producing both table and wine grapes.',
    'cultivationSteps': [
      'Land Preparation',
      'Planting',
      'Trellis System Setup',
      'Pruning',
      'Irrigation and Fertigation',
      'Harvesting',
    ],
    'imagePath': 'assets/images/crops/grapes.jpg',
  },
  {
    'id': 10,
    'name': 'Jowar',
    'nameHi': 'ज्वार',
    'nameMr': 'ज्वारी',
    'scientificName': 'Sorghum bicolor',
    'category': 'Cereal',
    'season': 'Kharif/Rabi',
    'sowingMonth': 6,
    'harvestingMonth': 10,
    'duration': '100-120 days',
    'soilType': 'Well-drained soil, pH 6.0-8.5',
    'waterRequirement': 'Low-Medium (400-600mm)',
    'temperature': '25-35°C',
    'fertilizers': {
      'nitrogen': '80 kg/ha',
      'phosphorus': '40 kg/ha',
      'potassium': '40 kg/ha',
    },
    'spacing': '45cm x 15cm',
    'yield': '25-35 quintals/ha',
    'diseases': ['Grain Mold', 'Charcoal Rot', 'Rust'],
    'pests': ['Shoot Fly', 'Stem Borer', 'Aphids'],
    'description': 'Jowar is a major staple food crop in Maharashtra, especially in drought-prone areas.',
    'cultivationSteps': [
      'Seed Selection',
      'Land Preparation',
      'Sowing',
      'Thinning',
      'Fertilization',
      'Harvesting and Threshing',
    ],
    'imagePath': 'assets/images/crops/jowar.jpg',
  },
  // Additional crops can be added here...
];
EOF

# Create util files
cat > lib/utils/constants.dart << 'EOF'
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
EOF

cat > lib/utils/helpers.dart << 'EOF'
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
EOF

echo "Remaining core files generated successfully!"
