import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Theme mode stored in local storage for persistence
/// SESSION CACHE: Theme preference is cached using SharedPreferences
/// so it persists across app restarts.
class ThemeService {
  static const String _themeKey = 'theme_mode';

  /// Get saved theme mode
  static Future<ThemeMode> getThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeKey);
      if (savedTheme != null) {
        switch (savedTheme) {
          case 'light':
            return ThemeMode.light;
          case 'dark':
            return ThemeMode.dark;
          case 'system':
          default:
            return ThemeMode.system;
        }
      }
    } catch (e) {
      debugPrint('[ThemeService] Error getting theme mode: $e');
    }
    return ThemeMode.system; // Default to system
  }

  /// Save theme mode
  static Future<void> setThemeMode(ThemeMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String value;
      switch (mode) {
        case ThemeMode.light:
          value = 'light';
          break;
        case ThemeMode.dark:
          value = 'dark';
          break;
        case ThemeMode.system:
          value = 'system';
          break;
      }
      await prefs.setString(_themeKey, value);
    } catch (e) {
      debugPrint('[ThemeService] Error saving theme mode: $e');
    }
  }
}
