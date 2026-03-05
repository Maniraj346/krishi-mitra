import 'package:flutter/material.dart';

abstract class AppLocalizations {
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String get appName;
  String get welcome;
  String get selectLanguage;
  String get continue_;
  String get registration;
  String get login;
  String get name;
  String get phone;
  String get email;
  String get village;
  String get district;
  String get state;
  String get register;
  String get alreadyHaveAccount;
  String get home;
  String get crops;
  String get diseases;
  String get weather;
  String get market;
  String get settings;
  String get search;
  String get category;
  String get all;
  String get cereal;
  String get pulse;
  String get vegetable;
  String get fruit;
  String get cashCrop;
  String get spice;
  String get cropDetails;
  String get scientificName;
  String get season;
  String get sowingMonth;
  String get harvestingMonth;
  String get duration;
  String get soilType;
  String get waterRequirement;
  String get temperature;
  String get fertilizers;
  String get spacing;
  String get yield;
  String get diseasesList;
  String get pestsList;
  String get cultivationSteps;
  String get description;
  String get diseaseDetection;
  String get takePhoto;
  String get chooseFromGallery;
  String get analyzing;
  String get weatherForecast;
  String get today;
  String get tomorrow;
  String get humidity;
  String get windSpeed;
  String get rainfall;
  String get marketPrices;
  String get commodity;
  String get minPrice;
  String get maxPrice;
  String get modalPrice;
  String get smartWaterAdvisory;
  String get irrigationAdvice;
  String get waterSaving;
  String get cropCalendar;
  String get soilTracker;
  String get videoLibrary;
  String get language;
  String get theme;
  String get light;
  String get dark;
  String get notifications;
  String get about;
  String get logout;
  String get query;
  String get askQuestion;
  String get voiceInput;
  String get typeYourQuestion;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'hi', 'mr'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    switch (locale.languageCode) {
      case 'hi':
        return AppLocalizationsHi();
      case 'mr':
        return AppLocalizationsMr();
      default:
        return AppLocalizationsEn();
    }
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

// English
class AppLocalizationsEn extends AppLocalizations {
  @override
  String get appName => 'Krishi Mitra';
  @override
  String get welcome => 'Welcome';
  @override
  String get selectLanguage => 'Select Language';
  @override
  String get continue_ => 'Continue';
  @override
  String get registration => 'Registration';
  @override
  String get login => 'Login';
  @override
  String get name => 'Name';
  @override
  String get phone => 'Phone Number';
  @override
  String get email => 'Email (Optional)';
  @override
  String get village => 'Village';
  @override
  String get district => 'District';
  @override
  String get state => 'State';
  @override
  String get register => 'Register';
  @override
  String get alreadyHaveAccount => 'Already have an account? Login';
  @override
  String get home => 'Home';
  @override
  String get crops => 'Crops';
  @override
  String get diseases => 'Diseases';
  @override
  String get weather => 'Weather';
  @override
  String get market => 'Market';
  @override
  String get settings => 'Settings';
  @override
  String get search => 'Search';
  @override
  String get category => 'Category';
  @override
  String get all => 'All';
  @override
  String get cereal => 'Cereal';
  @override
  String get pulse => 'Pulse';
  @override
  String get vegetable => 'Vegetable';
  @override
  String get fruit => 'Fruit';
  @override
  String get cashCrop => 'Cash Crop';
  @override
  String get spice => 'Spice';
  @override
  String get cropDetails => 'Crop Details';
  @override
  String get scientificName => 'Scientific Name';
  @override
  String get season => 'Season';
  @override
  String get sowingMonth => 'Sowing Month';
  @override
  String get harvestingMonth => 'Harvesting Month';
  @override
  String get duration => 'Duration';
  @override
  String get soilType => 'Soil Type';
  @override
  String get waterRequirement => 'Water Requirement';
  @override
  String get temperature => 'Temperature';
  @override
  String get fertilizers => 'Fertilizers';
  @override
  String get spacing => 'Spacing';
  @override
  String get yield => 'Yield';
  @override
  String get diseasesList => 'Common Diseases';
  @override
  String get pestsList => 'Common Pests';
  @override
  String get cultivationSteps => 'Cultivation Steps';
  @override
  String get description => 'Description';
  @override
  String get diseaseDetection => 'Disease Detection';
  @override
  String get takePhoto => 'Take Photo';
  @override
  String get chooseFromGallery => 'Choose from Gallery';
  @override
  String get analyzing => 'Analyzing...';
  @override
  String get weatherForecast => 'Weather Forecast';
  @override
  String get today => 'Today';
  @override
  String get tomorrow => 'Tomorrow';
  @override
  String get humidity => 'Humidity';
  @override
  String get windSpeed => 'Wind Speed';
  @override
  String get rainfall => 'Rainfall';
  @override
  String get marketPrices => 'Market Prices';
  @override
  String get commodity => 'Commodity';
  @override
  String get minPrice => 'Min Price';
  @override
  String get maxPrice => 'Max Price';
  @override
  String get modalPrice => 'Modal Price';
  @override
  String get smartWaterAdvisory => 'Smart Water Advisory';
  @override
  String get irrigationAdvice => 'Irrigation Advice';
  @override
  String get waterSaving => 'Water Saving Tips';
  @override
  String get cropCalendar => 'Crop Calendar';
  @override
  String get soilTracker => 'Soil Tracker';
  @override
  String get videoLibrary => 'Video Library';
  @override
  String get language => 'Language';
  @override
  String get theme => 'Theme';
  @override
  String get light => 'Light';
  @override
  String get dark => 'Dark';
  @override
  String get notifications => 'Notifications';
  @override
  String get about => 'About';
  @override
  String get logout => 'Logout';
  @override
  String get query => 'Query';
  @override
  String get askQuestion => 'Ask a Question';
  @override
  String get voiceInput => 'Voice Input';
  @override
  String get typeYourQuestion => 'Type your question...';
}

// Hindi
class AppLocalizationsHi extends AppLocalizations {
  @override
  String get appName => 'कृषि मित्र';
  @override
  String get welcome => 'स्वागत है';
  @override
  String get selectLanguage => 'भाषा चुनें';
  @override
  String get continue_ => 'जारी रखें';
  @override
  String get registration => 'पंजीकरण';
  @override
  String get login => 'लॉगिन';
  @override
  String get name => 'नाम';
  @override
  String get phone => 'फोन नंबर';
  @override
  String get email => 'ईमेल (वैकल्पिक)';
  @override
  String get village => 'गांव';
  @override
  String get district => 'जिला';
  @override
  String get state => 'राज्य';
  @override
  String get register => 'पंजीकरण करें';
  @override
  String get alreadyHaveAccount => 'पहले से खाता है? लॉगिन करें';
  @override
  String get home => 'होम';
  @override
  String get crops => 'फसलें';
  @override
  String get diseases => 'रोग';
  @override
  String get weather => 'मौसम';
  @override
  String get market => 'बाजार';
  @override
  String get settings => 'सेटिंग्स';
  @override
  String get search => 'खोजें';
  @override
  String get category => 'श्रेणी';
  @override
  String get all => 'सभी';
  @override
  String get cereal => 'अनाज';
  @override
  String get pulse => 'दाल';
  @override
  String get vegetable => 'सब्जी';
  @override
  String get fruit => 'फल';
  @override
  String get cashCrop => 'नकदी फसल';
  @override
  String get spice => 'मसाला';
  @override
  String get cropDetails => 'फसल विवरण';
  @override
  String get scientificName => 'वैज्ञानिक नाम';
  @override
  String get season => 'मौसम';
  @override
  String get sowingMonth => 'बुवाई का महीना';
  @override
  String get harvestingMonth => 'कटाई का महीना';
  @override
  String get duration => 'अवधि';
  @override
  String get soilType => 'मिट्टी का प्रकार';
  @override
  String get waterRequirement => 'पानी की आवश्यकता';
  @override
  String get temperature => 'तापमान';
  @override
  String get fertilizers => 'उर्वरक';
  @override
  String get spacing => 'दूरी';
  @override
  String get yield => 'उत्पादन';
  @override
  String get diseasesList => 'सामान्य रोग';
  @override
  String get pestsList => 'सामान्य कीट';
  @override
  String get cultivationSteps => 'खेती के चरण';
  @override
  String get description => 'विवरण';
  @override
  String get diseaseDetection => 'रोग पहचान';
  @override
  String get takePhoto => 'फोटो लें';
  @override
  String get chooseFromGallery => 'गैलरी से चुनें';
  @override
  String get analyzing => 'विश्लेषण कर रहे हैं...';
  @override
  String get weatherForecast => 'मौसम पूर्वानुमान';
  @override
  String get today => 'आज';
  @override
  String get tomorrow => 'कल';
  @override
  String get humidity => 'नमी';
  @override
  String get windSpeed => 'हवा की गति';
  @override
  String get rainfall => 'वर्षा';
  @override
  String get marketPrices => 'बाजार मूल्य';
  @override
  String get commodity => 'वस्तु';
  @override
  String get minPrice => 'न्यूनतम मूल्य';
  @override
  String get maxPrice => 'अधिकतम मूल्य';
  @override
  String get modalPrice => 'औसत मूल्य';
  @override
  String get smartWaterAdvisory => 'स्मार्ट पानी सलाह';
  @override
  String get irrigationAdvice => 'सिंचाई सलाह';
  @override
  String get waterSaving => 'पानी बचाने के उपाय';
  @override
  String get cropCalendar => 'फसल कैलेंडर';
  @override
  String get soilTracker => 'मिट्टी ट्रैकर';
  @override
  String get videoLibrary => 'वीडियो पुस्तकालय';
  @override
  String get language => 'भाषा';
  @override
  String get theme => 'थीम';
  @override
  String get light => 'हल्का';
  @override
  String get dark => 'गहरा';
  @override
  String get notifications => 'सूचनाएं';
  @override
  String get about => 'के बारे में';
  @override
  String get logout => 'लॉगआउट';
  @override
  String get query => 'प्रश्न';
  @override
  String get askQuestion => 'प्रश्न पूछें';
  @override
  String get voiceInput => 'आवाज से प्रश्न';
  @override
  String get typeYourQuestion => 'अपना प्रश्न टाइप करें...';
}

// Marathi  
class AppLocalizationsMr extends AppLocalizations {
  @override
  String get appName => 'कृषी मित्र';
  @override
  String get welcome => 'स्वागत आहे';
  @override
  String get selectLanguage => 'भाषा निवडा';
  @override
  String get continue_ => 'पुढे जा';
  @override
  String get registration => 'नोंदणी';
  @override
  String get login => 'लॉगिन';
  @override
  String get name => 'नाव';
  @override
  String get phone => 'फोन नंबर';
  @override
  String get email => 'ईमेल (ऐच्छिक)';
  @override
  String get village => 'गाव';
  @override
  String get district => 'जिल्हा';
  @override
  String get state => 'राज्य';
  @override
  String get register => 'नोंदणी करा';
  @override
  String get alreadyHaveAccount => 'आधीच खाते आहे? लॉगिन करा';
  @override
  String get home => 'होम';
  @override
  String get crops => 'पिके';
  @override
  String get diseases => 'रोग';
  @override
  String get weather => 'हवामान';
  @override
  String get market => 'बाजार';
  @override
  String get settings => 'सेटिंग्ज';
  @override
  String get search => 'शोधा';
  @override
  String get category => 'श्रेणी';
  @override
  String get all => 'सर्व';
  @override
  String get cereal => 'धान्य';
  @override
  String get pulse => 'डाळ';
  @override
  String get vegetable => 'भाजीपाला';
  @override
  String get fruit => 'फळ';
  @override
  String get cashCrop => 'नगदी पीक';
  @override
  String get spice => 'मसाला';
  @override
  String get cropDetails => 'पीक तपशील';
  @override
  String get scientificName => 'वैज्ञानिक नाव';
  @override
  String get season => 'हंगाम';
  @override
  String get sowingMonth => 'पेरणी महिना';
  @override
  String get harvestingMonth => 'कापणी महिना';
  @override
  String get duration => 'कालावधी';
  @override
  String get soilType => 'माती प्रकार';
  @override
  String get waterRequirement => 'पाण्याची गरज';
  @override
  String get temperature => 'तापमान';
  @override
  String get fertilizers => 'खते';
  @override
  String get spacing => 'अंतर';
  @override
  String get yield => 'उत्पादन';
  @override
  String get diseasesList => 'सामान्य रोग';
  @override
  String get pestsList => 'सामान्य किडे';
  @override
  String get cultivationSteps => 'लागवड पायऱ्या';
  @override
  String get description => 'वर्णन';
  @override
  String get diseaseDetection => 'रोग ओळख';
  @override
  String get takePhoto => 'फोटो काढा';
  @override
  String get chooseFromGallery => 'गॅलरीमधून निवडा';
  @override
  String get analyzing => 'विश्लेषण करत आहे...';
  @override
  String get weatherForecast => 'हवामान अंदाज';
  @override
  String get today => 'आज';
  @override
  String get tomorrow => 'उद्या';
  @override
  String get humidity => 'आर्द्रता';
  @override
  String get windSpeed => 'वाऱ्याचा वेग';
  @override
  String get rainfall => 'पाऊस';
  @override
  String get marketPrices => 'बाजार भाव';
  @override
  String get commodity => 'वस्तू';
  @override
  String get minPrice => 'किमान किंमत';
  @override
  String get maxPrice => 'कमाल किंमत';
  @override
  String get modalPrice => 'सरासरी किंमत';
  @override
  String get smartWaterAdvisory => 'स्मार्ट पाणी सल्ला';
  @override
  String get irrigationAdvice => 'सिंचन सल्ला';
  @override
  String get waterSaving => 'पाणी वाचवण्याचे उपाय';
  @override
  String get cropCalendar => 'पीक दिनदर्शिका';
  @override
  String get soilTracker => 'माती ट्रॅकर';
  @override
  String get videoLibrary => 'व्हिडिओ संग्रह';
  @override
  String get language => 'भाषा';
  @override
  String get theme => 'थीम';
  @override
  String get light => 'हलका';
  @override
  String get dark => 'गडद';
  @override
  String get notifications => 'सूचना';
  @override
  String get about => 'बद्दल';
  @override
  String get logout => 'लॉगआउट';
  @override
  String get query => 'प्रश्न';
  @override
  String get askQuestion => 'प्रश्न विचारा';
  @override
  String get voiceInput => 'आवाजातून प्रश्न';
  @override
  String get typeYourQuestion => 'तुमचा प्रश्न टाइप करा...';
}
