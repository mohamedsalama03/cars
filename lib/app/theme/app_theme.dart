import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B5FFF),
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFF0B5FFF),
          secondary: const Color(0xFFFF6A00),
          tertiary: const Color(0xFF18A07A),
          surface: const Color(0xFFF7F8FC),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFFF3F5FA),
      textTheme: ThemeData.light().textTheme.apply(
        bodyColor: const Color(0xFF101828),
        displayColor: const Color(0xFF101828),
      ),
    );
  }
}
