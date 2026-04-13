import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import '../core/theme/app_theme.dart';
import 'summary_screen.dart';

class TrackWorkoutScreen extends StatefulWidget {
  const TrackWorkoutScreen({super.key});

  @override
  State<TrackWorkoutScreen> createState() => _TrackWorkoutScreenState();
}

class _TrackWorkoutScreenState extends State<TrackWorkoutScreen> {
  int _seconds = 30;
  Timer? _timer;
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() => _seconds--);
        if (_seconds < 5) HapticFeedback.selectionClick();
      } else {
        _timer?.cancel();
        _showNextExercise();
      }
    });
  }

  void _showNextExercise() {
    HapticFeedback.heavyImpact();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const SummaryScreen()));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('SESSION IN PROGRESS'),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Hero(
            tag: 'workout_image',
            child: Container(
              height: 220,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                image: const DecorationImage(
                  image: AssetImage('assets/image/fitness_app.jpg'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(color: AppTheme.primaryLemon.withOpacity(0.2), blurRadius: 20)
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),
          const Text('PUSH-UPS', style: TextStyle(fontFamily: 'Bebas', fontSize: 45, color: AppTheme.primaryLemon)),
          const Text('SET 1 OF 3', style: TextStyle(color: Colors.grey, letterSpacing: 2)),

          const Spacer(),

          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 180, height: 180,
                child: CircularProgressIndicator(
                  value: _seconds / 30,
                  strokeWidth: 12,
                  backgroundColor: Colors.white10,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryLemon),
                ),
              ),
              Text(
                '0:$_seconds',
                style: const TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(50.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildControlBtn(Icons.skip_previous, () {}),
                const SizedBox(width: 30),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppTheme.primaryLemon,
                  child: IconButton(
                    icon: Icon(_isActive ? Icons.pause : Icons.play_arrow, size: 40, color: Colors.black),
                    onPressed: () {
                      setState(() {
                        _isActive = !_isActive;
                        _isActive ? _startTimer() : _timer?.cancel();
                      });
                    },
                  ),
                ),
                const SizedBox(width: 30),
                _buildControlBtn(Icons.skip_next, _showNextExercise),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlBtn(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24),
      ),
      child: IconButton(icon: Icon(icon, color: Colors.white), onPressed: onTap),
    );
  }
}