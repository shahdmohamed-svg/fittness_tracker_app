import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NOTIFICATIONS')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.notifications_active_outlined, size: 80, color: AppTheme.primaryLemon),
            const SizedBox(height: 20),
            const Text('Your next workout starts in 30 mins!', style: TextStyle(fontSize: 18)),
            const Text('Keep the momentum going!', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
