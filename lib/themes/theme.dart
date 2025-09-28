import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: const MaterialColor(
      0xFF388E3C,
      <int, Color>{
        50: Color(0xFFE8F5E9),
        100: Color(0xFFC8E6C9),
        200: Color(0xFFA5D6A7),
        300: Color(0xFF81C784),
        400: Color(0xFF66BB6A),
        500: Color(0xFF4CAF50), // standard green
        600: Color(0xFF43A047),
        700: Color(0xFF388E3C), // darker green
        800: Color(0xFF2E7D32),
        900: Color(0xFF1B5E20),// Very dark purple
      },
    ),
    cardColor: const Color(0xFF2E2E2E),
    shadowColor: Colors.black54,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B5E20),
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white, fontSize: 16),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
      primarySwatch: const MaterialColor(
        0xFF388E3C,
        <int, Color>{
          50: Color(0xFFE8F5E9),
          100: Color(0xFFC8E6C9),
          200: Color(0xFFA5D6A7),
          300: Color(0xFF81C784),
          400: Color(0xFF66BB6A),
          500: Color(0xFF4CAF50), // standard green
          600: Color(0xFF43A047),
          700: Color(0xFF388E3C), // darker green
          800: Color(0xFF2E7D32),
          900: Color(0xFF1B5E20), // Very dark purple
        },
      ),
    cardColor: const Color(0xFF2E2E2E),
    shadowColor: Colors.black54,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B5E20),
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white, fontSize: 16),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );
}