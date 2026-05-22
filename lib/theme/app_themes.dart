import 'package:flutter/material.dart';

class AppThemes {
  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFB388FF), // roxo mais elegante
      brightness: Brightness.dark,
    ),

    scaffoldBackgroundColor: const Color(
      0xFF1B0A2A,
    ), // fundo roxo escuro uniforme

    cardColor: const Color(0xFF2A0F3D), // cards mais suaves e consistentes

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B0A2A),
      foregroundColor: Colors.white,
      elevation: 0,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1B0A2A),
      selectedItemColor: Color(0xFFB388FF),
      unselectedItemColor: Colors.white54,
      type: BottomNavigationBarType.fixed,
    ),

    dividerTheme: const DividerThemeData(color: Colors.white12, thickness: 0.6),
  );
  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF7C4DFF), // roxo moderno
      brightness: Brightness.light,
    ),

    scaffoldBackgroundColor: const Color(0xFFF6F2FF), // branco com leve roxo

    cardColor: const Color(0xFFFFFFFF),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF6F2FF),
      foregroundColor: Colors.black,
      elevation: 0,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFF7C4DFF),
      unselectedItemColor: Colors.black45,
      type: BottomNavigationBarType.fixed,
    ),

    dividerTheme: const DividerThemeData(color: Colors.black12, thickness: 0.6),
  );
}
