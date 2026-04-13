
import 'package:flutter/material.dart';

String globalUserName = "USER NAME";
String globalWeight = "0";
String globalHeight = "0";
String globalAge = "0";
class AppTheme {
  static const Color primaryLemon = Color(0xFFD4E157);
  static const Color accentLemon = Color(0xFFC0CA33);
  static const Color backgroundBlack = Color(0xFF000000);
  static const Color surfaceGrey = Color(0xFF1A1A1A);
  static const Color surfaceGreyLighter = Color(0xFF2C2C2C);


  static const RadialGradient mainBackgroundGradient = RadialGradient(
    center: Alignment.topLeft,
    radius: 1.5,
    colors: [
      surfaceGreyLighter,
      backgroundBlack,
    ],
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.transparent,

    fontFamily: 'BebasNeue',

    colorScheme: const ColorScheme.dark(
      primary: primaryLemon,
      secondary: accentLemon,
      surface: surfaceGrey,
      onPrimary: Colors.black,
      onSurface: Colors.white,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceGreyLighter,
      labelStyle: const TextStyle(color: Colors.grey),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: primaryLemon, width: 2),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryLemon,
        foregroundColor: Colors.black,
        textStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surfaceGrey,
      selectedItemColor: primaryLemon,
      unselectedItemColor: Colors.grey,
    ),
  );
}