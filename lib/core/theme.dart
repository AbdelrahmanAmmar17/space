import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const black = Color(0xFF0E0E0E);
  static const white = Color(0xFFFFFFFF);
  static const red = Color(0xFFEE403D);
}

ThemeData appTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.black,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.red,
      surface: AppColors.black,
    ),
    textTheme: TextTheme(
      titleLarge: GoogleFonts.spaceGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),
      bodyLarge: GoogleFonts.spaceGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.white,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.all(16),
        elevation: 0,
        shape: const StadiumBorder(),
        textStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
