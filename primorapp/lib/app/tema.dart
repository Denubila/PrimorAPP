import 'package:flutter/material.dart';

/// Color base de la marca (ciruela).
const Color colorSemilla = Color(0xFF8E3B6A);

/// Tema Material 3 en modo claro.
ThemeData temaClaro() {
  final esquema = ColorScheme.fromSeed(seedColor: colorSemilla);
  return ThemeData(
    colorScheme: esquema,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: esquema.surface,
      scrolledUnderElevation: 1,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: esquema.outlineVariant),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
    ),
  );
}
