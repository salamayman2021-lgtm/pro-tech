import 'package:flutter/material.dart';

class AppTheme {
  static const carbonBlue = Color(0xFF0D1B2A);
  static const neonGreen = Color(0xFF00E676);
  static const warningYellow = Color(0xFFFFC107);
  static const dangerRed = Color(0xFFE53935);
  static const cardBg = Color(0xFFF6F8FB);

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: carbonBlue),
      scaffoldBackgroundColor: const Color(0xFFF7F8FA),
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: carbonBlue,
        foregroundColor: Colors.white,
      ),
      cardTheme: CardTheme(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        color: cardBg,
      ),
    );
  }
}
