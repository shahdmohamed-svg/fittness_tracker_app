import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDiLHq4k0mvuo6I4llIqVTUttuKCfiYZD8",
        appId: "1:168536291901:android:115c1eb789b9ee8c49c854",
        messagingSenderId: "168536291901",
        projectId: "fit-trackapp",
      ),
    );
  } catch (e) {
    debugPrint("Firebase Initialization Error: $e");
  }
  runApp(const FitTrackApp());
}

class FitTrackApp extends StatelessWidget {
  const FitTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Neon Fitness',
      theme: AppTheme.darkTheme,
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A1A1A), Color(0xFF000000)],
            ),
          ),
          child: child,
        );
      },
      home: const SplashScreen(),
    );
  }

}