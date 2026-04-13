import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class WorkortDetailScreen extends StatelessWidget {
  const WorkortDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                'assets/image/fitness_app.jpg',
                fit: BoxFit.cover,
              ),
              title: const Text(
                'FULL BODY SHRED',
                style: TextStyle(
                  fontFamily: 'Bebas',
                  letterSpacing: 2,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildDetailIcon(Icons.timer_outlined, '45 Min'),
                      _buildDetailIcon(Icons.local_fire_department_outlined, '350 Kcal'),
                      _buildDetailIcon(Icons.fitness_center_outlined, 'Intermediate'),
                    ],
                  ),
                  const SizedBox(height: 30),

                  const Text(
                    'WORKOUT STEPS',
                    style: TextStyle(
                      fontFamily: 'Bebas',
                      fontSize: 24,
                      color: AppTheme.primaryLemon,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 15),

                  _buildExerciseStep('1', 'Warm up', '05:00'),
                  _buildExerciseStep('2', 'Push Ups', '3 Sets x 12'),
                  _buildExerciseStep('3', 'Squats', '3 Sets x 15'),
                  _buildExerciseStep('4', 'Plank', '01:00 Min'),
                  _buildExerciseStep('5', 'Cool Down', '05:00'),

                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                      },
                      child: const Text(
                        'START WORKOUT NOW',
                        style: TextStyle(fontSize: 18, letterSpacing: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primaryLemon, size: 28),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
      ],
    );
  }

  Widget _buildExerciseStep(String number, String title, String reps) {
    return Container(
      margin: const EdgeInsets.only (bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppTheme.surfaceGrey,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.primaryLemon,
            radius: 15,
            child: Text(number, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 15),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(reps, style: const TextStyle(color: AppTheme.primaryLemon)),
        ],
      ),
    );
  }
}