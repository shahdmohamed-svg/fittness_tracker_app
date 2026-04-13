import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkMode = true;
  bool _healthSync = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SETTINGS'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionHeader('ACCOUNT & NOTIFICATIONS'),
          _buildSettingsSwitch(
            'Push Notifications',
            'Get alerts for your workouts',
            _notificationsEnabled,
                (val) => setState(() => _notificationsEnabled = val),
          ),
          _buildSettingsSwitch(
            'Sync with Health App',
            'Connect with Apple Health / Google Fit',
            _healthSync,
                (val) => setState(() => _healthSync = val),
          ),

          const SizedBox(height: 30),

          _buildSectionHeader('APPEARANCE & PRIVACY'),
          _buildSettingsSwitch(
            'Dark Mode',
            'Keep it sleek and black',
            _darkMode,
                (val) => setState(() => _darkMode = val),
          ),
          _buildSimpleTile(Icons.language, 'Language', 'English (US)'),
          _buildSimpleTile(Icons.lock_outline, 'Privacy Policy', ''),

          const SizedBox(height: 30),

          _buildSectionHeader('SUPPORT'),
          _buildSimpleTile(Icons.info_outline, 'App Version', '1.0.0'),
          _buildSimpleTile(Icons.star_border, 'Rate the App', ''),

          const SizedBox(height: 40),

          Center(
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'Delete Account',
                style: TextStyle(color: Colors.redAccent, decoration: TextDecoration.underline),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Bebas',
          fontSize: 18,
          color: AppTheme.primaryLemon,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildSettingsSwitch(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only (bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.surfaceGrey,
        borderRadius: BorderRadius.circular(15),
      ),
      child: SwitchListTile(
        activeColor: AppTheme.primaryLemon,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildSimpleTile(IconData icon, String title, String trailingText) {
    return Container(
      margin: const EdgeInsets.only( bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.surfaceGrey,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryLemon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText.isNotEmpty)
              Text(trailingText, style: const TextStyle(color: Colors.grey)),
            const SizedBox(width: 5),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}
