import 'package:flutter/material.dart';

/// Brand seed used for both light and dark color schemes.
const Color brandSeed = Color(0xFF00658D);

/// Builds the app theme from the brand seed.
///
/// `ColorScheme.fromSeed` keeps the tonal palette coherent across every
/// Material 3 component, and the explicit `primary` keeps the existing brand
/// color exactly as-is instead of an algorithmically nudged tone.
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: brandSeed,
    brightness: brightness,
  ).copyWith(
    primary: brightness == Brightness.light ? brandSeed : const Color(0xFF83CFFF),
    onPrimary: brightness == Brightness.light
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF00344B),
    error: brightness == Brightness.light
        ? const Color(0xFFBA1A1A)
        : const Color(0xFFFFB4AB),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0.5,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: scheme.surface,
      selectedItemColor: scheme.primary,
      unselectedItemColor: scheme.onSurfaceVariant,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );
}

/// Light color scheme, kept for direct `colorScheme:` uses.
final ColorScheme lightColorScheme = buildTheme(Brightness.light).colorScheme;

/// Dark color scheme, kept for direct `colorScheme:` uses.
final ColorScheme darkColorScheme = buildTheme(Brightness.dark).colorScheme;
