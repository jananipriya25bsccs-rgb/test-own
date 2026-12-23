import 'package:flutter/material.dart';

/// Color tokens for TinyAuthors' Material 3 Light ("Storybook Day")
/// and Dark ("Bedtime Cozy") themes.
abstract final class AppColors {
  // Storybook Day (Light)
  static const Color lightBackground = Color(0xFFFFF8EE); // Warm Cream
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFFFEEDB);
  static const Color lightPrimary = Color(0xFFFF8A3D); // Sunny Mango
  static const Color lightSecondary = Color(0xFF2BB6B4); // Sky Teal
  static const Color lightTertiary = Color(0xFF7C5CFC); // Berry Plum
  static const Color lightSuccess = Color(0xFF3CC17E); // Meadow Green
  static const Color lightHighlight = Color(0xFFFF6B7A); // Soft Coral
  static const Color lightTextPrimary = Color(0xFF2D2A3E);
  static const Color lightTextSecondary = Color(0xFF635F7A);
  static const Color lightOutline = Color(0xFFEBDCCB);

  // Bedtime Cozy (Dark)
  static const Color darkBackground = Color(0xFF181A2E); // Bedtime Indigo
  static const Color darkSurface = Color(0xFF242742);
  static const Color darkSurfaceVariant = Color(0xFF2F3354);
  static const Color darkPrimary = Color(0xFFFFA463);
  static const Color darkSecondary = Color(0xFF55D1CF);
  static const Color darkTertiary = Color(0xFFA18BFF);
  static const Color darkSuccess = Color(0xFF5ED89A);
  static const Color darkHighlight = Color(0xFFFF8B97);
  static const Color darkTextPrimary = Color(0xFFF6F2EC);
  static const Color darkTextSecondary = Color(0xFFC2BED8);
  static const Color darkOutline = Color(0xFF3B4068);

  // Warm accent palette for covers, badges, and avatars
  static const List<Color> storybookPalette = <Color>[
    Color(0xFFFF8A3D), // Sunny Mango
    Color(0xFF2BB6B4), // Sky Teal
    Color(0xFF7C5CFC), // Berry Plum
    Color(0xFF3CC17E), // Meadow Green
    Color(0xFFFF6B7A), // Soft Coral
    Color(0xFFFFC145), // Buttercup Gold
    Color(0xFF4F9DFB), // Blueberry Sky
    Color(0xFFE86FB0), // Cotton Candy
  ];

  /// Safely parses a hex color string like `#FF8A3D` or `FF8A3D`.
  static Color fromHex(String hex, {Color fallback = lightPrimary}) {
    final cleaned = hex.trim().replaceFirst('#', '');
    if (cleaned.length == 6) {
      final value = int.tryParse('FF$cleaned', radix: 16);
      if (value != null) {
        return Color(value);
      }
    } else if (cleaned.length == 8) {
      final value = int.tryParse(cleaned, radix: 16);
      if (value != null) {
        return Color(value);
      }
    }
    return fallback;
  }
}
