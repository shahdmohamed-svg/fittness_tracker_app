import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder(
              duration: const Duration(seconds: 1),
              tween: Tween<double>(begin: 0, end: 1),
              builder: (context, double value, child) {
                return Transform.scale(
                  scale: value,
                  child: Icon(Icons.stars, size: 120, color: AppTheme.primaryLemon),
                );
              },
            ),
            const SizedBox(height: 20),
            const Text('WORKOUT COMPLETE!', style: TextStyle(fontFamily: 'Bebas', fontSize: 35, color: Colors.white)),
            const Text('You are stronger than yesterday', style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 40),

            _buildSummaryCard('Calories', '450', 'kcal', 1),
            _buildSummaryCard('Time', '32:15', 'min', 2),
            _buildSummaryCard('Avg Heart', '125', 'bpm', 3),

            const SizedBox(height: 50),
            SizedBox(
              width: double.infinity, height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('BACK TO HOME'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, String unit, int delay) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 400 * delay),
      tween: Tween<Offset>(begin: const Offset(-1, 0), end: const Offset(0, 0)),
      builder: (context, Offset offset, child) {
        return FractionalTranslation(
          translation: offset,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppTheme.surfaceGrey,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppTheme.primaryLemon.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(color: Colors.grey)),
                Text('$value $unit', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryLemon)),
              ],
            ),
          ),
        );
      },
    );
  }
}
