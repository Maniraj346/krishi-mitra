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
