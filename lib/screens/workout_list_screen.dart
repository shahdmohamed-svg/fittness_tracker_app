import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'workout_detail_screen.dart';

class WorkoutListScreen extends StatelessWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WORKOUT PLANS'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('RECOMMENDED FOR YOU',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          const SizedBox(height: 15),

          _buildMainWorkoutCard(
            context,
            'Full Body Shred',
            '45 min • Intermediate',
            'assets/image/fitness_app.jpg',
          ),

          const SizedBox(height: 30),
          const Text('CATEGORIES',
              style: TextStyle(fontFamily: 'Bebas', fontSize: 24, letterSpacing: 1.2)),
          const SizedBox(height: 15),

          _buildCategoryItem(context, 'ARM EXERCISES', '12 Exercises', Icons.fitness_center),
          _buildCategoryItem(context, 'CHEST WORKOUT', '10 Exercises', Icons.accessibility_new),
          _buildCategoryItem(context, 'LEG DAY', '8 Exercises', Icons.directions_run),
          _buildCategoryItem(context, 'YOGA & STRETCH', '15 Exercises', Icons.self_improvement),
        ],
      ),
    );
  }

  Widget _buildMainWorkoutCard(BuildContext context, String title, String subtitle, String imagePath) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const WorkortDetailScreen())),
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              Text(subtitle, style: const TextStyle(color: AppTheme.primaryLemon, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, String title, String count, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom : 15),
      decoration: BoxDecoration(
        color: AppTheme.surfaceGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: AppTheme.primaryLemon.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: AppTheme.primaryLemon),
        ),
        title: Text(title, style: const TextStyle(fontFamily: 'Bebas', fontSize: 18, letterSpacing: 1)),
        subtitle: Text(count, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: () {
        },
      ),
    );
  }
}