import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_screen.dart';
import '../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/image/fitness_app.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black.withOpacity(0.6),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bolt,
                    size: 100,
                    color: AppTheme.primaryLemon,
                    shadows: [
                      Shadow(
                        color: AppTheme.primaryLemon.withOpacity(0.8),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'FIT TRACK',
                    style: TextStyle(
                      fontFamily: 'Bebas',
                      fontSize: 50,
                      color: AppTheme.primaryLemon,
                      letterSpacing: 5,
                      shadows: [
                        Shadow(
                          color: AppTheme.primaryLemon.withOpacity(0.5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const SizedBox(
                    width: 40,
                    child: LinearProgressIndicator(
                      color: AppTheme.primaryLemon,
                      backgroundColor: Colors.white10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
