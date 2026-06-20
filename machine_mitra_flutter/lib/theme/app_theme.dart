import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFFF7A00);
  
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: Color(0xFF0B132B),
        surface: Color(0xFFFFFFFF),
        error: Color(0xFFEF4444),
      ),
      cardColor: const Color(0xFFFFFFFF),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Color(0xFF111827)),
        bodyMedium: TextStyle(color: Color(0xFF6B7280)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFFFFFFF),
        foregroundColor: Color(0xFF111827),
        elevation: 0,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: const Color(0xFF04091A),
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: Color(0xFF0B132B),
        surface: Color(0xFF0B132B),
        error: Color(0xFFEF4444),
      ),
      cardColor: const Color(0xFF0B132B),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Color(0xFFFFFFFF)),
        bodyMedium: TextStyle(color: Color(0xFFA1A1AA)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0B132B),
        foregroundColor: Color(0xFFFFFFFF),
        elevation: 0,
      ),
    );
  }
}
