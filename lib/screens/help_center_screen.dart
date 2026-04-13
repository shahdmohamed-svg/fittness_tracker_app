import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HELP CENTER')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHelpTile('How to track my progress?'),
          _buildHelpTile('Can I sync with Apple Health?'),
          _buildHelpTile('How to reset my password?'),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text('CONTACT SUPPORT'),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpTile(String question) {
    return ExpansionTile(
      title: Text(question, style: const TextStyle(color: Colors.white)),
      iconColor: AppTheme.primaryLemon,
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Text('You can find all details in your profile settings under privacy section.', style: TextStyle(color: Colors.grey[400])),
        ),
      ],
    );
  }
}