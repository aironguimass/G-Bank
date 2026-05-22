import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  static const String _themeKey = 'isDarkMode';

  ThemeMode _thememode = ThemeMode.dark;
  ThemeMode get thememode => _thememode;
  bool get isDark => _thememode == ThemeMode.dark;

  ThemeController() {
    _loadTheme();
  }

  void toggleTheme() async {
    if (_thememode == ThemeMode.dark) {
      _thememode = ThemeMode.light;
    } else {
      _thememode = ThemeMode.dark;
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, _thememode == ThemeMode.dark);
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? true;
    _thememode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
