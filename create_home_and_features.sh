#!/bin/bash

# Create home_screen.dart with bottom navigation
cat > lib/screens/home_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/crop_provider.dart';
import 'crop_library_screen.dart';
import 'settings_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    final List<Widget> _screens = [
      _buildHomeTab(context),
      const CropLibraryScreen(),
      _buildPlaceholderScreen('Disease Detection'),
      _buildPlaceholderScreen('Weather'),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Notifications
            },
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.agriculture),
            label: l10n.crops,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.camera_alt),
            label: l10n.diseaseDetection,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.wb_sunny),
            label: l10n.weather,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: l10n.settings,
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.welcome}, ${user?.name ?? "Farmer"}!',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          
          // Quick Actions
          Text(
            'Quick Actions',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _buildQuickActionCard(
                icon: Icons.agriculture,
                title: l10n.crops,
                color: Colors.green,
                onTap: () {
                  setState(() {
                    _selectedIndex = 1;
                  });
                },
              ),
              _buildQuickActionCard(
                icon: Icons.camera_alt,
                title: l10n.diseaseDetection,
                color: Colors.orange,
                onTap: () {
                  setState(() {
                    _selectedIndex = 2;
                  });
                },
              ),
              _buildQuickActionCard(
                icon: Icons.wb_sunny,
                title: l10n.weather,
                color: Colors.blue,
                onTap: () {
                  setState(() {
                    _selectedIndex = 3;
                  });
                },
              ),
              _buildQuickActionCard(
                icon: Icons.shopping_cart,
                title: l10n.marketPrices,
                color: Colors.purple,
                onTap: () {
                  // Navigate to market prices
                },
              ),
              _buildQuickActionCard(
                icon: Icons.water_drop,
                title: l10n.smartWaterAdvisory,
                color: Colors.cyan,
                onTap: () {
                  // Navigate to water advisory
                },
              ),
              _buildQuickActionCard(
                icon: Icons.calendar_today,
                title: l10n.cropCalendar,
                color: Colors.teal,
                onTap: () {
                  // Navigate to crop calendar
                },
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Recent Updates
          Text(
            'Recent Updates',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          
          Card(
            child: ListTile(
              leading: const Icon(Icons.info, color: Color(0xFF2E7D32)),
              title: const Text('Welcome to Krishi Mitra!'),
              subtitle: const Text('Your complete farming companion'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: color,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholderScreen(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.construction,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          Text(
            '$title',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Coming Soon',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
EOF

# Create crop_library_screen.dart
cat > lib/screens/crop_library_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/crop_provider.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import 'crop_detail_screen.dart';

class CropLibraryScreen extends StatefulWidget {
  const CropLibraryScreen({Key? key}) : super(key: key);

  @override
  State<CropLibraryScreen> createState() => _CropLibraryScreenState();
}

class _CropLibraryScreenState extends State<CropLibraryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cropProvider = Provider.of<CropProvider>(context);
    final langCode = Provider.of<LanguageProvider>(context).locale.languageCode;

    return Column(
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: l10n.search,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  cropProvider.searchCrops('');
                },
              ),
            ),
            onChanged: (value) {
              cropProvider.searchCrops(value);
            },
          ),
        ),
        
        // Category Filter
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cropProvider.categories.length,
            itemBuilder: (context, index) {
              final category = cropProvider.categories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(category),
                  selected: false,
                  onSelected: (selected) {
                    cropProvider.filterByCategory(category);
                  },
                ),
              );
            },
          ),
        ),
        
        // Crop List
        Expanded(
          child: cropProvider.crops.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.search_off, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      Text(
                        'No crops found',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cropProvider.crops.length,
                  itemBuilder: (context, index) {
                    final crop = cropProvider.crops[index];
                    String cropName;
                    switch (langCode) {
                      case 'hi':
                        cropName = crop.nameHi;
                        break;
                      case 'mr':
                        cropName = crop.nameMr;
                        break;
                      default:
                        cropName = crop.name;
                    }

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFF2E7D32),
                          child: Text(
                            cropName[0].toUpperCase(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(cropName),
                        subtitle: Text(crop.scientificName),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CropDetailScreen(crop: crop),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
EOF

# Create crop_detail_screen.dart
cat > lib/screens/crop_detail_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/crop_model.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import '../utils/helpers.dart';

class CropDetailScreen extends StatelessWidget {
  final Crop crop;

  const CropDetailScreen({Key? key, required this.crop}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final langCode = Provider.of<LanguageProvider>(context).locale.languageCode;

    String cropName;
    switch (langCode) {
      case 'hi':
        cropName = crop.nameHi;
        break;
      case 'mr':
        cropName = crop.nameMr;
        break;
      default:
        cropName = crop.name;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(cropName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image (placeholder)
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.green[100],
              child: Icon(
                Icons.agriculture,
                size: 80,
                color: Colors.green[700],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Basic Info
                  Text(
                    cropName,
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    crop.scientificName,
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  _buildInfoCard(
                    l10n.category,
                    crop.category,
                    Icons.category,
                  ),
                  
                  _buildInfoCard(
                    l10n.season,
                    crop.season,
                    Icons.calendar_month,
                  ),
                  
                  _buildInfoCard(
                    l10n.sowingMonth,
                    Helpers.getMonthName(crop.sowingMonth, langCode),
                    Icons.push_pin,
                  ),
                  
                  _buildInfoCard(
                    l10n.harvestingMonth,
                    Helpers.getMonthName(crop.harvestingMonth, langCode),
                    Icons.agriculture,
                  ),
                  
                  _buildInfoCard(
                    l10n.duration,
                    crop.duration,
                    Icons.timer,
                  ),
                  
                  _buildInfoCard(
                    l10n.soilType,
                    crop.soilType,
                    Icons.terrain,
                  ),
                  
                  _buildInfoCard(
                    l10n.waterRequirement,
                    crop.waterRequirement,
                    Icons.water_drop,
                  ),
                  
                  _buildInfoCard(
                    l10n.temperature,
                    crop.temperature,
                    Icons.thermostat,
                  ),
                  
                  _buildInfoCard(
                    l10n.yield,
                    crop.yield,
                    Icons.trending_up,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Description
                  Text(
                    l10n.description,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    crop.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Cultivation Steps
                  Text(
                    l10n.cultivationSteps,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...crop.cultivationSteps.asMap().entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: const Color(0xFF2E7D32),
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF2E7D32)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
EOF

# Create settings_screen.dart
cat > lib/screens/settings_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import 'language_selection_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final langProvider = Provider.of<LanguageProvider>(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // User Info Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xFF2E7D32),
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  authProvider.currentUser?.name ?? 'User',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  authProvider.currentUser?.phone ?? '',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Language Setting
        ListTile(
          leading: const Icon(Icons.language),
          title: Text(l10n.language),
          subtitle: Text(langProvider.currentLanguageName),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(l10n.selectLanguage),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildLanguageOption(context, 'en', 'English'),
                    _buildLanguageOption(context, 'hi', 'हिंदी'),
                    _buildLanguageOption(context, 'mr', 'मराठी'),
                  ],
                ),
              ),
            );
          },
        ),
        
        const Divider(),
        
        // Theme Setting
        SwitchListTile(
          secondary: Icon(
            themeProvider.themeMode == ThemeMode.dark
                ? Icons.dark_mode
                : Icons.light_mode,
          ),
          title: Text(l10n.theme),
          subtitle: Text(
            themeProvider.themeMode == ThemeMode.dark
                ? l10n.dark
                : l10n.light,
          ),
          value: themeProvider.themeMode == ThemeMode.dark,
          onChanged: (value) {
            themeProvider.toggleTheme();
          },
        ),
        
        const Divider(),
        
        // About
        ListTile(
          leading: const Icon(Icons.info),
          title: Text(l10n.about),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            showAboutDialog(
              context: context,
              applicationName: l10n.appName,
              applicationVersion: '1.0.0',
              applicationIcon: const Icon(
                Icons.agriculture,
                size: 48,
                color: Color(0xFF2E7D32),
              ),
              children: [
                const Text(
                  'An AI-powered agriculture advisory app for regional farmers.',
                ),
              ],
            );
          },
        ),
        
        const Divider(),
        
        // Logout
        ListTile(
          leading: const Icon(Icons.logout, color: Colors.red),
          title: Text(
            l10n.logout,
            style: const TextStyle(color: Colors.red),
          ),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(l10n.logout),
                content: const Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      authProvider.logout();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LanguageSelectionScreen(),
                        ),
                      );
                    },
                    child: const Text('Logout'),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildLanguageOption(BuildContext context, String code, String name) {
    return ListTile(
      title: Text(name),
      onTap: () {
        Provider.of<LanguageProvider>(context, listen: false).setLanguage(code);
        Navigator.pop(context);
      },
    );
  }
}
EOF

echo "Created home, crop library, crop detail, and settings screens!"

