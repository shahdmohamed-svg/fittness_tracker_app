import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
class WorkoutHistoryScreen extends StatelessWidget {
  const WorkoutHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HISTORY')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHistoryItem('Leg Day', '45 min', '320 kcal', 'Yesterday'),
          _buildHistoryItem('Push Workout', '50 min', '400 kcal', '2 days ago'),
          _buildHistoryItem('Yoga Flow', '30 min', '150 kcal', 'Last Monday'),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String title, String duration, String calories, String date) {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppTheme.surfaceGrey, Colors.black]),
        borderRadius: BorderRadius.circular(15),
        border: const Border(left: BorderSide(color: AppTheme.primaryLemon, width: 4)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          Column(
            children: [
              Text(duration, style: const TextStyle(color: AppTheme.primaryLemon, fontWeight: FontWeight.bold)),
              Text(calories, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}