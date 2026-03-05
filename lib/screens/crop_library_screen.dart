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
