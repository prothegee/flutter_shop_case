import 'package:flutter/material.dart';
import '../services/theme_service.dart';

/// Theme Provider - Manages light/dark theme with system auto-detect
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  /// Check if currently in dark mode
  bool get isDarkMode {
    switch (_themeMode) {
      case ThemeMode.dark:
        return true;
      case ThemeMode.light:
        return false;
      case ThemeMode.system:
        // For system default, we can't know without BuildContext
        // but this will be resolved by MaterialApp
        return false;
    }
  }

  /// Initialize - load saved theme preference
  Future<void> init() async {
    _themeMode = await ThemeService.getThemeMode();
    notifyListeners();
  }

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await ThemeService.setThemeMode(mode);
    notifyListeners();
  }

  /// Toggle between light and dark
  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await ThemeService.setThemeMode(_themeMode);
    notifyListeners();
  }
}
