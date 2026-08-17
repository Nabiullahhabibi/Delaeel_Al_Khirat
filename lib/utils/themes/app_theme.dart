import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme({required Color textColor, String? fontFamily}) {
    final String effectiveFontFamily =
        (fontFamily == null || fontFamily.isEmpty)
            ? 'Scheherazade New'
            : fontFamily;
    TextTheme textTheme = ThemeData.light().textTheme;
    textTheme = textTheme.apply(fontFamily: effectiveFontFamily);

    final Color effectiveTextColor = textColor;
    textTheme = _applyTextColor(textTheme, effectiveTextColor);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF8F5EF),
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xFF0E6B50),
        onPrimary: Color(0xFFFFFFFF),
        primaryContainer: Color(0xFFDCEFE6),
        onPrimaryContainer: Color(0xFF0B3A2C),
        secondary: Color(0xFF4F5B59),
        onSecondary: Color(0xFFFFFFFF),
        secondaryContainer: Color(0xFFE3E9E7),
        onSecondaryContainer: Color(0xFF24302E),
        tertiary: Color(0xFF8A6A3D),
        onTertiary: Color(0xFFFFFFFF),
        tertiaryContainer: Color(0xFFF3E4CF),
        onTertiaryContainer: Color(0xFF3A2A12),
        error: Color(0xFFB3261E),
        onError: Color(0xFFFFFFFF),
        errorContainer: Color(0xFFF9DEDC),
        onErrorContainer: Color(0xFF410E0B),
        surface: Color(0xFFFFFBF4),
        onSurface: Color(0xFF1B1A17),
        surfaceVariant: Color(0xFFE8E1D7),
        onSurfaceVariant: Color(0xFF4C463E),
        outline: Color(0xFF8B8075),
        outlineVariant: Color(0xFFD6CBBE),
        shadow: Color(0xFF000000),
        inverseSurface: Color(0xFF2F2B26),
        onInverseSurface: Color(0xFFF4EFE6),
        inversePrimary: Color(0xFF79C7AA),
        scrim: Color(0xFF000000),
      ),
      textTheme: textTheme,
      fontFamily: effectiveFontFamily,
    );
  }

  static ThemeData darkTheme({required Color textColor, String? fontFamily}) {
    final String effectiveFontFamily =
        (fontFamily == null || fontFamily.isEmpty)
            ? 'Scheherazade New'
            : fontFamily;
    TextTheme textTheme = ThemeData.dark().textTheme;
    textTheme = textTheme.apply(fontFamily: effectiveFontFamily);

    final Color effectiveTextColor =
        textColor.value == Colors.black.value ? Colors.white : textColor;
    textTheme = _applyTextColor(textTheme, effectiveTextColor);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0D1412),
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: Color(0xFF79C7AA),
        onPrimary: Color(0xFF0B2E23),
        primaryContainer: Color(0xFF0F3E31),
        onPrimaryContainer: Color(0xFFCFEDE1),
        secondary: Color(0xFFC2B8A9),
        onSecondary: Color(0xFF2B251D),
        secondaryContainer: Color(0xFF3A332A),
        onSecondaryContainer: Color(0xFFE6DED1),
        tertiary: Color(0xFFE0C69A),
        onTertiary: Color(0xFF3A2A12),
        tertiaryContainer: Color(0xFF4C3A1F),
        onTertiaryContainer: Color(0xFFF3E4CF),
        error: Color(0xFFF2B8B5),
        onError: Color(0xFF601410),
        errorContainer: Color(0xFF8C1D18),
        onErrorContainer: Color(0xFFF9DEDC),
        surface: Color(0xFF121A17),
        onSurface: Color(0xFFE7E1D8),
        surfaceVariant: Color(0xFF2E2A24),
        onSurfaceVariant: Color(0xFFC9BFB2),
        outline: Color(0xFF8C8274),
        outlineVariant: Color(0xFF3A332C),
        shadow: Color(0xFF000000),
        inverseSurface: Color(0xFFE7E1D8),
        onInverseSurface: Color(0xFF2F2B26),
        inversePrimary: Color(0xFF0E6B50),
        scrim: Color(0xFF000000),
      ),
      textTheme: textTheme,
      fontFamily: effectiveFontFamily,
    );
  }

  static TextTheme _applyTextColor(TextTheme base, Color color) {
    return base.copyWith(
      displayLarge: base.displayLarge?.copyWith(color: color),
      displayMedium: base.displayMedium?.copyWith(color: color),
      displaySmall: base.displaySmall?.copyWith(color: color),
      headlineLarge: base.headlineLarge?.copyWith(color: color),
      headlineMedium: base.headlineMedium?.copyWith(color: color),
      headlineSmall: base.headlineSmall?.copyWith(color: color),
      titleLarge: base.titleLarge?.copyWith(color: color),
      titleMedium: base.titleMedium?.copyWith(color: color),
      titleSmall: base.titleSmall?.copyWith(color: color),
      bodyLarge: base.bodyLarge?.copyWith(color: color),
      bodyMedium: base.bodyMedium?.copyWith(color: color),
      bodySmall: base.bodySmall?.copyWith(color: color),
      labelLarge: base.labelLarge?.copyWith(color: color),
      labelMedium: base.labelMedium?.copyWith(color: color),
      labelSmall: base.labelSmall?.copyWith(color: color),
    );
  }
}
