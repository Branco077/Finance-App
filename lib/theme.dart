import 'package:flutter/material.dart';

final appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFEAF9F7),
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF6EDAD0),
    secondary: Color(0xFF4FBDBA),
    surface: Colors.white,
    background: Color(0xFFEAF9F7),
    error: Color(0xFFF87171),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Color(0xFF0F3D3A),
  ),
  cardTheme: CardThemeData(
    elevation: 6,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
);
