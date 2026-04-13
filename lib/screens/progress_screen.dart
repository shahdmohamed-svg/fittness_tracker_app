import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../core/theme/app_theme.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('YOUR PROGRESS'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('WEEKLY ACTIVITY',
                style: TextStyle(fontFamily: 'Bebas', fontSize: 24, letterSpacing: 1.2)),
            const SizedBox(height: 20),

            Container(
              height: 250,
              padding: const EdgeInsets.only(right: 20, top: 20, bottom: 10),
              decoration: BoxDecoration(
                color: AppTheme.surfaceGrey,
                borderRadius: BorderRadius.circular(25),
              ),
              child: LineChart(
                _mainChartData(),
              ),
            ),

            const SizedBox(height: 30),

            const Text('ACHIEVEMENTS',
                style: TextStyle(fontFamily: 'Bebas', fontSize: 24, letterSpacing: 1.2)),
            const SizedBox(height: 15),

            Row(
              children: [
                _buildSmallStatCard('Weight', '75.5 kg', Icons.monitor_weight_outlined),
                const SizedBox(width: 15),
                _buildSmallStatCard('BMI', '22.4', Icons.shutter_speed),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primaryLemon.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primaryLemon.withOpacity(0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.stars, color: AppTheme.primaryLemon, size: 40),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      "You're doing great! You burned 15% more calories than last week.",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  LineChartData _mainChartData() {
    return LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots:  [
            FlSpot(0, 3),
            FlSpot(2, 5),
            FlSpot(4, 4),
            FlSpot(6, 8),
            FlSpot(8, 6),
            FlSpot(10, 9),
          ],
          isCurved: true,
          color: AppTheme.primaryLemon,
          barWidth: 5,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            color: AppTheme.primaryLemon.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  Widget _buildSmallStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surfaceGrey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppTheme.primaryLemon, size: 30),
            const SizedBox(height: 15),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}