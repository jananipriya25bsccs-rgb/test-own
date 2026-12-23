import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic theme extension for child-friendly accent colors not directly
/// represented in Material 3's default [ColorScheme].
@immutable
class TinyAuthorsColors extends ThemeExtension<TinyAuthorsColors> {
  const TinyAuthorsColors({
    required this.success,
    required this.highlight,
    required this.cardSurface,
    required this.softSurface,
    required this.starGold,
  });

  final Color success;
  final Color highlight;
  final Color cardSurface;
  final Color softSurface;
  final Color starGold;

  static const TinyAuthorsColors light = TinyAuthorsColors(
    success: AppColors.lightSuccess,
    highlight: AppColors.lightHighlight,
    cardSurface: AppColors.lightSurface,
    softSurface: AppColors.lightSurfaceVariant,
    starGold: Color(0xFFFFB703),
  );

  static const TinyAuthorsColors dark = TinyAuthorsColors(
    success: AppColors.darkSuccess,
    highlight: AppColors.darkHighlight,
    cardSurface: AppColors.darkSurface,
    softSurface: AppColors.darkSurfaceVariant,
    starGold: Color(0xFFFFD166),
  );

  @override
  TinyAuthorsColors copyWith({
    Color? success,
    Color? highlight,
    Color? cardSurface,
    Color? softSurface,
    Color? starGold,
  }) {
    return TinyAuthorsColors(
      success: success ?? this.success,
      highlight: highlight ?? this.highlight,
      cardSurface: cardSurface ?? this.cardSurface,
      softSurface: softSurface ?? this.softSurface,
      starGold: starGold ?? this.starGold,
    );
  }

  @override
  TinyAuthorsColors lerp(ThemeExtension<TinyAuthorsColors>? other, double t) {
    if (other is! TinyAuthorsColors) {
      return this;
    }
    return TinyAuthorsColors(
      success: Color.lerp(success, other.success, t) ?? success,
      highlight: Color.lerp(highlight, other.highlight, t) ?? highlight,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t) ?? cardSurface,
      softSurface: Color.lerp(softSurface, other.softSurface, t) ?? softSurface,
      starGold: Color.lerp(starGold, other.starGold, t) ?? starGold,
    );
  }
}

/// Convenience accessor for [TinyAuthorsColors].
extension TinyAuthorsThemeX on BuildContext {
  TinyAuthorsColors get tinyColors =>
      Theme.of(this).extension<TinyAuthorsColors>() ?? TinyAuthorsColors.light;
}

/// Material 3 Light ("Storybook Day") and Dark ("Bedtime Cozy") themes.
abstract final class AppTheme {
  static const double cardRadius = 20;
  static const double minTouchTarget = 48;

  static ThemeData get lightTheme => _buildTheme(
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: AppColors.lightPrimary,
          onPrimary: Colors.white,
          primaryContainer: Color(0xFFFFE1C8),
          onPrimaryContainer: Color(0xFF4B2100),
          secondary: AppColors.lightSecondary,
          onSecondary: Colors.white,
          secondaryContainer: Color(0xFFCDF3F2),
          onSecondaryContainer: Color(0xFF063D3C),
          tertiary: AppColors.lightTertiary,
          onTertiary: Colors.white,
          tertiaryContainer: Color(0xFFE7E0FF),
          onTertiaryContainer: Color(0xFF281674),
          error: AppColors.lightHighlight,
          onError: Colors.white,
          surface: AppColors.lightBackground,
          onSurface: AppColors.lightTextPrimary,
          surfaceContainerHighest: AppColors.lightSurfaceVariant,
          onSurfaceVariant: AppColors.lightTextSecondary,
          outline: AppColors.lightOutline,
        ),
        cardColor: AppColors.lightSurface,
        extensions: const <ThemeExtension<dynamic>>[TinyAuthorsColors.light],
      );

  static ThemeData get darkTheme => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.darkPrimary,
          onPrimary: Color(0xFF3E1C00),
          primaryContainer: Color(0xFF5A3114),
          onPrimaryContainer: Color(0xFFFFE2CB),
          secondary: AppColors.darkSecondary,
          onSecondary: Color(0xFF053332),
          secondaryContainer: Color(0xFF1A4B4A),
          onSecondaryContainer: Color(0xFFCBF6F5),
          tertiary: AppColors.darkTertiary,
          onTertiary: Color(0xFF1F125C),
          tertiaryContainer: Color(0xFF3B2D7A),
          onTertiaryContainer: Color(0xFFECE6FF),
          error: AppColors.darkHighlight,
          onError: Color(0xFF4A0D16),
          surface: AppColors.darkBackground,
          onSurface: AppColors.darkTextPrimary,
          surfaceContainerHighest: AppColors.darkSurfaceVariant,
          onSurfaceVariant: AppColors.darkTextSecondary,
          outline: AppColors.darkOutline,
        ),
        cardColor: AppColors.darkSurface,
        extensions: const <ThemeExtension<dynamic>>[TinyAuthorsColors.dark],
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color cardColor,
    required List<ThemeExtension<dynamic>> extensions,
  }) {
    final isDark = brightness == Brightness.dark;
    final baseTextTheme =
        isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme;

    final textTheme = baseTextTheme
        .copyWith(
          displaySmall: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            height: 1.15,
          ),
          headlineMedium: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            height: 1.2,
          ),
          headlineSmall: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
          titleLarge: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
          bodyLarge: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w500,
            height: 1.45,
          ),
          bodyMedium: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.4,
          ),
          labelLarge: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
          labelMedium: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        )
        .apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        );

    final roundedCardShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(cardRadius),
      side: BorderSide(color: colorScheme.outline.withAlpha(isDark ? 160 : 200)),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      extensions: extensions,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: isDark ? 0 : 1,
        shadowColor: Colors.black.withAlpha(20),
        shape: roundedCardShape,
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(minTouchTarget, minTouchTarget),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(minTouchTarget, minTouchTarget),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: BorderSide(color: colorScheme.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(minTouchTarget, minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide(color: colorScheme.outline),
        labelStyle: textTheme.labelMedium,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        elevation: 2,
        indicatorColor: colorScheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textTheme.labelMedium!.copyWith(
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData>((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: cardColor,
        indicatorColor: colorScheme.primaryContainer,
        selectedIconTheme: IconThemeData(color: colorScheme.onPrimaryContainer),
        unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
        selectedLabelTextStyle: textTheme.labelMedium!.copyWith(
          fontWeight: FontWeight.w800,
          color: colorScheme.onSurface,
        ),
        unselectedLabelTextStyle: textTheme.labelMedium!.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outline.withAlpha(180),
        thickness: 1,
      ),
    );
  }
}
