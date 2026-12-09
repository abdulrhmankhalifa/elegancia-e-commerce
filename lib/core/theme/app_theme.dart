import 'package:elegancia/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.primary,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      elevation: 0,
    ),
    textTheme: TextTheme(
      titleLarge: GoogleFonts.crimsonText(
        fontSize: 20,
        fontWeight: FontWeight.normal,
        color: AppColors.onPrimary,
      ),
      titleMedium: GoogleFonts.crimsonText(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.onPrimary,
      ),
      titleSmall: GoogleFonts.crimsonText(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
      ),
      displayLarge: GoogleFonts.crimsonText(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
      ),
      displayMedium: GoogleFonts.crimsonText(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.onPrimary,
      ),
      displaySmall: GoogleFonts.crimsonText(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: AppColors.secondary,
      ),
      bodySmall: GoogleFonts.crimsonText(
        fontSize: 10,
        fontWeight: FontWeight.normal,
        color: AppColors.onPrimary,
      ),
      bodyMedium: GoogleFonts.crimsonText(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.onPrimary,
      ),
    ),
  );
}
