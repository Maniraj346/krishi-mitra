// Common Crop Diseases in Maharashtra
final List<Map<String, dynamic>> diseasesData = [
  // Rice Diseases
  {
    'id': 1,
    'name': 'Rice Blast',
    'nameHi': 'धान का झुलसा रोग',
    'nameMr': 'तांदळाचा ब्लास्ट रोग',
    'affectedCrops': ['Rice'],
    'symptoms': [
      'Diamond-shaped lesions on leaves',
      'White to grey centers with brown margins',
      'Neck rot causing lodging',
      'Panicle infection reduces grain filling'
    ],
    'cause': 'Fungal (Pyricularia oryzae)',
    'treatment': [
      'Spray Tricyclazole 75% WP @ 0.6g/liter',
      'Use Carbendazim 50% WP @ 1g/liter',
      'Remove infected plant debris',
      'Ensure proper drainage'
    ],
    'prevention': [
      'Use resistant varieties',
      'Avoid excessive nitrogen fertilizer',
      'Maintain proper plant spacing',
      'Remove alternative host plants'
    ],
    'imagePath': 'assets/images/diseases/rice_blast.jpg',
    'severity': 'High',
    'description': 'Most destructive disease of rice causing 30-50% yield loss.',
  },

  {
    'id': 2,
    'name': 'Brown Spot',
    'nameHi': 'भूरे धब्बे',
    'nameMr': 'तपकिरी डाग',
    'affectedCrops': ['Rice'],
    'symptoms': [
      'Small circular brown spots on leaves',
      'Spots enlarge and coalesce',
      'Seed discoloration',
      'Poor grain filling'
    ],
    'cause': 'Fungal (Bipolaris oryzae)',
    'treatment': [
      'Spray Mancozeb 75% WP @ 2g/liter',
      'Use Carbendazim + Mancozeb',
      'Improve soil fertility',
      'Remove infected leaves'
    ],
    'prevention': [
      'Use healthy seeds',
      'Apply balanced fertilizers',
      'Maintain soil health',
      'Crop rotation'
    ],
    'imagePath': 'assets/images/diseases/brown_spot.jpg',
    'severity': 'Medium',
    'description': 'Common in nutrient-deficient soils, reduces grain quality.',
  },

  // Cotton Diseases
  {
    'id': 3,
    'name': 'Cotton Wilt',
    'nameHi': 'कपास मुरझाना',
    'nameMr': 'कापूस कोमेजणे',
    'affectedCrops': ['Cotton'],
    'symptoms': [
      'Yellowing and drooping of leaves',
      'Browning of vascular tissues',
      'Sudden wilting of plant',
      'Death of entire plant'
    ],
    'cause': 'Fungal (Fusarium oxysporum)',
    'treatment': [
      'No cure once infected',
      'Remove and destroy infected plants',
      'Soil drenching with Carbendazim',
      'Improve drainage'
    ],
    'prevention': [
      'Use wilt-resistant varieties',
      'Treat seeds with fungicide',
      'Crop rotation with cereals',
      'Avoid waterlogging'
    ],
    'imagePath': 'assets/images/diseases/cotton_wilt.jpg',
    'severity': 'High',
    'description': 'Soil-borne disease causing severe yield loss in cotton.',
  },

  {
    'id': 4,
    'name': 'Bacterial Blight',
    'nameHi': 'जीवाणु अंगमारी',
    'nameMr': 'जिवाणू अंगमारी',
    'affectedCrops': ['Cotton', 'Rice'],
    'symptoms': [
      'Water-soaked lesions on leaves',
      'Black angular spots',
      'Boll rotting',
      'Leaf blight and defoliation'
    ],
    'cause': 'Bacterial (Xanthomonas)',
    'treatment': [
      'Spray Streptocycline 500ppm',
      'Use copper oxychloride',
      'Remove infected plant parts',
      'Avoid overhead irrigation'
    ],
    'prevention': [
      'Use disease-free seeds',
      'Seed treatment with antibiotics',
      'Proper spacing',
      'Field sanitation'
    ],
    'imagePath': 'assets/images/diseases/bacterial_blight.jpg',
    'severity': 'Medium',
    'description': 'Bacterial disease spread by rain and infected seeds.',
  },

  // Sugarcane Diseases
  {
    'id': 5,
    'name': 'Red Rot',
    'nameHi': 'लाल सड़न',
    'nameMr': 'लाल कुज',
    'affectedCrops': ['Sugarcane'],
    'symptoms': [
      'Reddening of internal tissues',
      'White patches inside stem',
      'Drying of leaves',
      'Hollow stems'
    ],
    'cause': 'Fungal (Colletotrichum falcatum)',
    'treatment': [
      'No effective chemical control',
      'Remove infected plants',
      'Hot water treatment of setts',
      'Use resistant varieties'
    ],
    'prevention': [
      'Use healthy seed cane',
      'Grow resistant varieties',
      'Roguing of infected clumps',
      'Avoid waterlogging'
    ],
    'imagePath': 'assets/images/diseases/red_rot.jpg',
    'severity': 'High',
    'description': 'Most destructive disease of sugarcane in India.',
  },

  // Wheat Diseases
  {
    'id': 6,
    'name': 'Wheat Rust',
    'nameHi': 'गेहूं का रतुआ',
    'nameMr': 'गहूचा गंज',
    'affectedCrops': ['Wheat'],
    'symptoms': [
      'Yellow/brown pustules on leaves',
      'Powdery mass of spores',
      'Leaf drying',
      'Reduced grain size'
    ],
    'cause': 'Fungal (Puccinia spp.)',
    'treatment': [
      'Spray Propiconazole 25% EC @ 0.1%',
      'Use Mancozeb 75% WP',
      '2-3 sprays at 10-day interval',
      'Start spray at first appearance'
    ],
    'prevention': [
      'Grow resistant varieties',
      'Early sowing',
      'Remove alternate hosts',
      'Balanced fertilization'
    ],
    'imagePath': 'assets/images/diseases/wheat_rust.jpg',
    'severity': 'High',
    'description': 'Can cause 50-70% yield loss if not controlled timely.',
  },

  // Soybean Diseases
  {
    'id': 7,
    'name': 'Soybean Rust',
    'nameHi': 'सोयाबीन का रतुआ',
    'nameMr': 'सोयाबीनचा गंज',
    'affectedCrops': ['Soybean'],
    'symptoms': [
      'Small tan to brown lesions',
      'Yellow halo around spots',
      'Premature defoliation',
      'Poor pod filling'
    ],
    'cause': 'Fungal (Phakopsora pachyrhizi)',
    'treatment': [
      'Spray Hexaconazole 5% EC @ 2ml/liter',
      'Use Carbendazim + Mancozeb',
      'Start spray at first symptoms',
      'Repeat after 15 days'
    ],
    'prevention': [
      'Early sowing',
      'Resistant varieties',
      'Crop rotation',
      'Remove crop debris'
    ],
    'imagePath': 'assets/images/diseases/soybean_rust.jpg',
    'severity': 'High',
    'description': 'Rapidly spreading disease in humid conditions.',
  },

  // Onion Diseases
  {
    'id': 8,
    'name': 'Purple Blotch',
    'nameHi': 'बैंगनी धब्बा',
    'nameMr': 'जांभळा डाग',
    'affectedCrops': ['Onion'],
    'symptoms': [
      'Small purple to brown spots',
      'Concentric rings on leaves',
      'Tip dieback',
      'Reduced bulb size'
    ],
    'cause': 'Fungal (Alternaria porri)',
    'treatment': [
      'Spray Mancozeb 75% WP @ 2.5g/liter',
      'Use Copper oxychloride',
      '3-4 sprays at 10-day interval',
      'Remove infected leaves'
    ],
    'prevention': [
      'Wide spacing',
      'Avoid overhead irrigation',
      'Crop rotation',
      'Use healthy transplants'
    ],
    'imagePath': 'assets/images/diseases/purple_blotch.jpg',
    'severity': 'Medium',
    'description': 'Common in humid weather, affects export quality.',
  },

  // General Pest
  {
    'id': 9,
    'name': 'Aphids',
    'nameHi': 'माहू/चेपा',
    'nameMr': 'टवटवी',
    'affectedCrops': ['Cotton', 'Wheat', 'Soybean', 'Vegetable'],
    'symptoms': [
      'Curling of leaves',
      'Sticky honeydew on plants',
      'Yellowing of leaves',
      'Sooty mold growth'
    ],
    'cause': 'Insect Pest',
    'treatment': [
      'Spray Imidacloprid 17.8% SL @ 0.3ml/liter',
      'Use Neem oil 5ml/liter',
      'Spray soap solution',
      'Release ladybird beetles'
    ],
    'prevention': [
      'Early detection',
      'Yellow sticky traps',
      'Avoid excessive nitrogen',
      'Maintain beneficial insects'
    ],
    'imagePath': 'assets/images/diseases/aphids.jpg',
    'severity': 'Medium',
    'description': 'Sap-sucking insects transmitting viral diseases.',
  },

  {
    'id': 10,
    'name': 'Bollworm Complex',
    'nameHi': 'गुलाबी सुंडी',
    'nameMr': 'गोळा अळी',
    'affectedCrops': ['Cotton'],
    'symptoms': [
      'Bored holes in bolls',
      'Damaged flowers and buds',
      'Lint contamination',
      'Reduced fiber quality'
    ],
    'cause': 'Insect Pest',
    'treatment': [
      'Spray Emamectin benzoate @ 0.4g/liter',
      'Use Spinosad 45% SC',
      'Alternate different insecticides',
      'Hand-pick and destroy larvae'
    ],
    'prevention': [
      'Grow Bt cotton',
      'Pheromone traps',
      'Crop rotation',
      'Remove alternate hosts'
    ],
    'imagePath': 'assets/images/diseases/bollworm.jpg',
    'severity': 'High',
    'description': 'Major pest causing economic loss in cotton cultivation.',
  },
];
