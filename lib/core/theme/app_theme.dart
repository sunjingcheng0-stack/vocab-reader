import 'package:flutter/material.dart';

class AppTheme {
  static const _seedColor = Color(0xFF4A90D9);

  // 纸质护眼配色
  static const Color paperBg = Color(0xFFF5F0E8);
  static const Color paperSurface = Color(0xFFF0EBE0);
  static const Color paperText = Color(0xFF3A3A3A);
  static const Color paperTextSecondary = Color(0xFF6B6B6B);

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: _seedColor,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(showDragHandle: true),
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: _seedColor,
    brightness: Brightness.dark,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(showDragHandle: true),
  );

  static final ThemeData paper = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: _seedColor,
    brightness: Brightness.light,
    scaffoldBackgroundColor: paperBg,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: paperText),
      bodyMedium: TextStyle(color: paperText),
      bodySmall: TextStyle(color: paperTextSecondary),
      titleLarge: TextStyle(color: paperText),
      titleMedium: TextStyle(color: paperText),
      titleSmall: TextStyle(color: paperTextSecondary),
      labelLarge: TextStyle(color: paperText),
      labelMedium: TextStyle(color: paperTextSecondary),
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      color: paperSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      showDragHandle: true,
      backgroundColor: paperSurface,
    ),
  );
}
