import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello, Athlete!', style: TextStyle(color: Colors.grey, fontSize: 16)),
                      Text('READY TO SWEAT?', style: TextStyle(fontFamily: 'Bebas', fontSize: 30, color: Colors.white)),
                    ],
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: AppTheme.surfaceGrey,
                    child: const Icon(Icons.notifications_none, color: AppTheme.primaryLemon),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.accentLemon, Color(0xFF451996)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('CALORIES BURNED', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 5),
                          const Text('1,450 kcal', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                            value: 0.7,
                            backgroundColor: Colors.white24,
                            color: AppTheme.primaryLemon,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    SizedBox(
                      height: 80,
                      width: 80,
                      child: PieChart(
                        PieChartData(
                          sectionsSpace: 0,
                          centerSpaceRadius: 25,
                          sections: [
                            PieChartSectionData(color: AppTheme.primaryLemon, value: 70, radius: 10, showTitle: false),
                            PieChartSectionData(color: Colors.white10, value: 30, radius: 8, showTitle: false),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              const Text('TODAY\'S ACTIVITY', style: TextStyle(fontFamily: 'Bebas', fontSize: 24, letterSpacing: 1.2)),
              const SizedBox(height: 15),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.1,
                children: [
                  _buildActivityCard('Steps', '8,432', Icons.directions_walk, Colors.orangeAccent),
                  _buildActivityCard('Heart Rate', '120 bpm', Icons.favorite, Colors.redAccent),
                  _buildActivityCard('Sleep', '7h 20m', Icons.nightlight_round, Colors.blueAccent),
                  _buildActivityCard('Water', '2.5 L', Icons.water_drop, Colors.cyanAccent),
                ],
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceGrey,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.primaryLemon.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.fitness_center, color: AppTheme.primaryLemon, size: 30),
                    const SizedBox(width: 15),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('UP NEXT', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        Text('Full Body Workout', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.play_circle_fill, color: AppTheme.primaryLemon, size: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityCard(String title, String value, IconData icon, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppTheme.surfaceGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}