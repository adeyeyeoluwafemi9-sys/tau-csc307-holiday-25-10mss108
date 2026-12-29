import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color _seed = Color(0xFF1D4E80);

  static final ThemeData light = _build(Brightness.light);
  static final ThemeData dark = _build(Brightness.dark);

  /// Header colour of the ID card. White text sits on it in both modes.
  static Color cardBand(Brightness brightness) => brightness == Brightness.dark
      ? const Color(0xFF1E3C5C)
      : const Color(0xFF14324F);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    // Surfaces are set by hand so cards stand apart from the page in each mode.
    final scheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    ).copyWith(
      surface: isDark ? const Color(0xFF0F141A) : const Color(0xFFF2F4F7),
      surfaceContainerLow: isDark ? const Color(0xFF19212A) : Colors.white,
      outlineVariant:
          isDark ? const Color(0xFF303C49) : const Color(0xFFD7DDE4),
    );
    final base = ThemeData(colorScheme: scheme);

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        scrolledUnderElevation: 0,
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
