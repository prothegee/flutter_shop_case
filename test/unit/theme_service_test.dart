import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_shop_case/services/theme_service.dart';

void main() {
  group('ThemeService', () {
    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
    });

    test('getThemeMode returns system by default', () async {
      final theme = await ThemeService.getThemeMode();

      expect(theme, ThemeMode.system);
    });

    test('setThemeMode and getThemeMode roundtrip for light', () async {
      await ThemeService.setThemeMode(ThemeMode.light);
      final theme = await ThemeService.getThemeMode();

      expect(theme, ThemeMode.light);
    });

    test('setThemeMode and getThemeMode roundtrip for dark', () async {
      await ThemeService.setThemeMode(ThemeMode.dark);
      final theme = await ThemeService.getThemeMode();

      expect(theme, ThemeMode.dark);
    });

    test('setThemeMode and getThemeMode roundtrip for system', () async {
      await ThemeService.setThemeMode(ThemeMode.system);
      final theme = await ThemeService.getThemeMode();

      expect(theme, ThemeMode.system);
    });
  });
}
