import 'package:flutter/material.dart';

/// Ink navy and amber: cool paper in light mode, obsidian in dark mode.
abstract final class AppTheme {
  static const ink = Color(0xFF13203A);
  static const amber = Color(0xFFF2AD3D);
  static const onInkMuted = Color(0xFFB4BED3);

  /// Makes every digit the same width so changing numbers don't jitter.
  static const tabular = [FontFeature.tabularFigures()];

  static ThemeData build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return _theme(
      brightness,
      primary: dark ? amber : ink,
      surface: dark ? const Color(0xFF0E131A) : const Color(0xFFEEF2F6),
      card: dark ? const Color(0xFF171F2A) : Colors.white,
      outline: dark ? const Color(0xFF303B4C) : const Color(0xFFCBD3DF),
    );
  }

  /// Used inside the readout panels, which stay dark in both modes.
  static ThemeData instrument(Brightness brightness) => _theme(
        Brightness.dark,
        primary: amber,
        surface: brightness == Brightness.dark
            ? const Color(0xFF18233B)
            : ink,
        card: const Color(0xFF22304F),
        outline: const Color(0xFF3D4B6B),
      );

  static ThemeData _theme(
    Brightness brightness, {
    required Color primary,
    required Color surface,
    required Color card,
    required Color outline,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2B4A7F),
      brightness: brightness,
    ).copyWith(
      primary: primary,
      onPrimary: brightness == Brightness.dark ? ink : Colors.white,
      secondaryContainer: amber,
      onSecondaryContainer: ink,
      surface: surface,
      surfaceContainerLow: card,
      outlineVariant: outline,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: surface,
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        scrolledUnderElevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        errorMaxLines: 3,
        enabledBorder: border(outline),
        focusedBorder: border(primary, 2),
        errorBorder: border(scheme.error),
        focusedErrorBorder: border(scheme.error, 2),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          shape: shape,
          side: BorderSide(color: outline),
          padding: EdgeInsets.zero,
          minimumSize: const Size(0, 44),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: shape,
          minimumSize: const Size(64, 52),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
