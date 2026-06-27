import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFF5F6FB),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF5363C6),
      primary: const Color(0xFF5363C6),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF5363C6),
      foregroundColor: Colors.white,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}
