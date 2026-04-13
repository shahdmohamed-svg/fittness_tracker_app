import 'package:fit_track_app/screens/community_screen.dart';
import 'package:fit_track_app/screens/help_center_screen.dart';
import 'package:fit_track_app/screens/notifications_screen.dart';
import 'package:fit_track_app/screens/workout_history_screen.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MY PROFILE'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (c) => const SettingsScreen()));
            },
            icon: const Icon(Icons.settings, color: AppTheme.primaryLemon),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: AppTheme.surfaceGrey,
                    child: const Icon(Icons.person, size: 80, color: AppTheme.primaryLemon),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: AppTheme.accentLemon, shape: BoxShape.circle),
                      child: const Icon(Icons.edit, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Text(
              globalUserName.toUpperCase(),
              style: const TextStyle(
                fontFamily: 'Bebas',
                fontSize: 32,
                letterSpacing: 2,
                color: AppTheme.primaryLemon,
                shadows: [
                  Shadow(
                    color: AppTheme.primaryLemon,
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
            const Text('Level: Pro Athlete', style: TextStyle(color: AppTheme.primaryLemon)),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildProfileStat('Weight', '$globalWeight kg'),
                  _buildProfileStat('Height', '$globalHeight cm'),
                  _buildProfileStat('Age', '$globalAge yo'),
                ],
              ),
            ),

            const SizedBox(height: 40),

            _buildProfileOption(Icons.people_outline, 'Community', () {Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CommunityScreen()),
            );}),
            _buildProfileOption(Icons.history, 'Workout History', () {Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WorkoutHistoryScreen()),
            );}),
            _buildProfileOption(Icons.notifications_none, 'Notifications', () {Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationsScreen()),
            );}),
            _buildProfileOption(Icons.help_outline, 'Help Center', () {Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HelpCenterScreen()),
            );}),

            const SizedBox(height: 20),

            ListTile(
              onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }

  Widget _buildProfileOption(IconData icon, String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Icon(icon, color: AppTheme.primaryLemon),
          title: Text(title, style: const TextStyle(fontSize: 16)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ),
        const Divider(color: Colors.white10, indent: 20, endIndent: 20),
      ],
    );
  }
}