import 'package:flutter/material.dart';

class InfinityColors {
  // Brand Colors
  static const Color champagne = Color(0xFFD4AF37); // Gold/Metallic
  static const Color champagneLight = Color(0xFFF3E5AB); // Soft Gold
  static const Color champagneDark = Color(0xFFA68B25); // Darker Gold for contrast

  // Backgrounds
  // "Marble" is often a texture, but we'll have a fallback solid distinct from white
  static const Color surface = Color(0xFFF9F7F2); // Warm Off-white
  static const Color cardSurface = Color(0xFFFFFFFF); // Pure white for cards

  // Text
  static const Color ink = Color(0xFF1A1A1A); // Almost Black
  static const Color inkLight = Color(0xFF6E6E6E); // Gray text
  static const Color inkLighter = Color(0xFF9E9E9E); // Disabled/Hint

  // Semantic
  static const Color error = Color(0xFFB00020);
  static const Color success = Color(0xFF2E7D32);

  // Opacity helper for "Glass" effect
  static Color glass(double opacity) => Colors.white.withOpacity(opacity);
}
