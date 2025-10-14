import 'package:flutter/material.dart';

class AppTheme {
  // Chanel-inspired colors
  static const Color chanelBlack = Color(0xFF000000);
  static const Color chanelWhite = Color(0xFFFFFFFF);
  static const Color chanelBeige = Color(0xFFF5F5DC);
  static const Color chanelGold = Color(0xFFD4AF37);
  static const Color chanelGrey = Color(0xFF808080);

  static ThemeData get theme {
    return ThemeData(
      primaryColor: chanelBlack,
      scaffoldBackgroundColor: chanelBeige,
      colorScheme: ColorScheme.light(
        primary: chanelBlack,
        secondary: chanelGold,
        surface: chanelWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: chanelBlack,
        foregroundColor: chanelWhite,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: chanelBlack,
          foregroundColor: chanelWhite,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: chanelWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: chanelBlack),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: chanelGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: chanelBlack, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
