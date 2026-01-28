import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'infinity_colors.dart';

class InfinityTypography {
  // Headings - Serif (Playfair Display is a classic luxury serif)
  static TextStyle get displayLarge => GoogleFonts.playfairDisplay(
        fontSize: 42,
        fontWeight: FontWeight.w600,
        color: InfinityColors.ink,
        letterSpacing: -0.5,
      );

  static TextStyle get displayMedium => GoogleFonts.playfairDisplay(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: InfinityColors.ink,
      );

  static TextStyle get displaySmall => GoogleFonts.playfairDisplay(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: InfinityColors.ink,
      );

  // Body - Sans (Lato or Inter gives a modern clean look to contrast serif)
  static TextStyle get bodyLarge => GoogleFonts.lato(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: InfinityColors.ink,
      );

  static TextStyle get bodyMedium => GoogleFonts.lato(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: InfinityColors.inkLight,
      );

  static TextStyle get button => GoogleFonts.lato(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.5,
      );

  static TextStyle get caption => GoogleFonts.lato(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: InfinityColors.inkLighter,
      );
}
