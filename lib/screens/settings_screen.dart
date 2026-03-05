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
