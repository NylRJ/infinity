import 'package:flutter/material.dart';
import 'infinity_colors.dart';
import 'infinity_typography.dart';

class InfinityTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: InfinityColors.surface,
      primaryColor: InfinityColors.champagne,
      colorScheme: ColorScheme.fromSeed(
        seedColor: InfinityColors.champagne,
        background: InfinityColors.surface,
        surface: InfinityColors.surface,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: InfinityTypography.displayLarge,
        displayMedium: InfinityTypography.displayMedium,
        displaySmall: InfinityTypography.displaySmall,
        bodyLarge: InfinityTypography.bodyLarge,
        bodyMedium: InfinityTypography.bodyMedium,
      ),

      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: InfinityTypography.displaySmall,
        iconTheme: const IconThemeData(color: InfinityColors.ink),
      ),

      // Card Theme (Styles moved to Custom Widgets to avoid type issues)
    );
  }
}
