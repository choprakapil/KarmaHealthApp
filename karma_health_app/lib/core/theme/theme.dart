import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF043b2b);
  static const Color accent = Color(0xFFd4af37);
  static const Color background = Color(0xFFfdfbf7);

  static ThemeData get theme {
    return ThemeData(
      primaryColor: primary,
      colorScheme: ColorScheme.fromSwatch().copyWith(secondary: accent),
      scaffoldBackgroundColor: background,
      textTheme: TextTheme(
        displayLarge: GoogleFonts.playfairDisplay(),
        displayMedium: GoogleFonts.playfairDisplay(),
        displaySmall: GoogleFonts.playfairDisplay(),
        headlineMedium: GoogleFonts.playfairDisplay(),
        headlineSmall: GoogleFonts.playfairDisplay(),
        titleLarge: GoogleFonts.playfairDisplay(),
        bodyLarge: GoogleFonts.lato(),
        bodyMedium: GoogleFonts.lato(),
      ),
    );
  }
}
