import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppThemes {
  static const String headerFont = 'FreeSerif';

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primaryLight,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundLight,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryLight,
      secondary: AppColors.accentLight,
      surface: AppColors.surfaceLight,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.onSurfaceLight,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldBackgroundLight,
      iconTheme: IconThemeData(color: AppColors.primaryLight),
      titleTextStyle: TextStyle(
        fontFamily: headerFont,
        color: AppColors.primaryLight,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
    ),
    textTheme: TextTheme(
      titleLarge: const TextStyle(
        fontFamily: headerFont,
        color: AppColors.textPrimaryLight,
        fontSize: 40,
      ),
      titleMedium: GoogleFonts.quicksand(color: AppColors.textSecondaryLight),
      bodyLarge: GoogleFonts.quicksand(color: AppColors.onSurfaceLight),
      bodyMedium: GoogleFonts.quicksand(color: AppColors.onSurfaceLight),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceLight,
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(color: AppColors.borderLight),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(color: AppColors.accentLight),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      hintStyle: GoogleFonts.quicksand(color: AppColors.textSecondaryLight),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        minimumSize: const Size(double.infinity, 54),
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundDark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryDark,
      secondary: AppColors.accentDark,
      surface: AppColors.surfaceDark,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.onSurfaceDark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surfaceDark,
      iconTheme: IconThemeData(color: AppColors.surfaceLight),
      titleTextStyle: TextStyle(
        fontFamily: headerFont,
        color: AppColors.surfaceLight,
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
    ),
    textTheme: TextTheme(
      titleLarge: const TextStyle(
        fontFamily: headerFont,
        color: AppColors.textPrimaryDark,
        fontWeight: FontWeight.bold,
        fontSize: 40,
      ),
      titleMedium: GoogleFonts.quicksand(color: AppColors.textSecondaryDark),
      bodyLarge: GoogleFonts.quicksand(color: AppColors.textSecondaryDark),
      bodyMedium: GoogleFonts.quicksand(color: AppColors.textSecondaryDark),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceDark,
      border: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(color: AppColors.borderDark),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(color: AppColors.accentDark),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      hintStyle: GoogleFonts.quicksand(color: AppColors.textSecondaryDark),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accentDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        minimumSize: const Size(double.infinity, 54),
        textStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );
}
