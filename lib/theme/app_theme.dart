import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryGreen = Color(0xFF0F9D28); 
  static const Color darkText = Color(0xFF000000);
  static const Color lightText = Color(0xFF757575);
  static const Color inputBorder = Color(0xFF135B21); 

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryGreen,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: GoogleFonts.outfit().fontFamily, // Use Outfit for a modern feel
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        headlineLarge: const TextStyle(
          color: darkText,
          fontWeight: FontWeight.w800,
          fontSize: 32,
        ),
        headlineMedium: const TextStyle(
          color: darkText,
          fontWeight: FontWeight.w700,
          fontSize: 24,
        ),
        bodyLarge: const TextStyle(
          color: darkText,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: const TextStyle(
          color: darkText,
          fontSize: 16,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: inputBorder, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryGreen, width: 2),
        ),
        labelStyle: const TextStyle(
          color: darkText,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
          elevation: 2,
        ),
      ),
    );
  }
}
