import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ThemeType { glass, typography, immersive }

class ThemeProvider extends ChangeNotifier {
  static const String _themePrefKey = 'selected_theme';
  ThemeType _currentTheme = ThemeType.glass;

  ThemeType get currentTheme => _currentTheme;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final String? themeString = prefs.getString(_themePrefKey);

    if (themeString != null) {
      _currentTheme = ThemeType.values.firstWhere(
        (e) => e.name == themeString,
        orElse: () => ThemeType.glass,
      );
      notifyListeners();
    }
  }

  Future<void> setTheme(ThemeType theme) async {
    if (_currentTheme != theme) {
      _currentTheme = theme;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themePrefKey, theme.name);
    }
  }
}
