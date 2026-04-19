import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_shop_case/providers/auth_provider.dart';
import 'package:flutter_shop_case/models/models.dart';

void main() {
  group('AuthProvider', () {
    late AuthProvider authProvider;

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      authProvider = AuthProvider();
    });

    test('initial state is unauthenticated', () {
      expect(authProvider.currentUser, isNull);
      expect(authProvider.isAuthenticated, false);
      expect(authProvider.isLoading, false);
      expect(authProvider.errorMessage, isNull);
    });

    test('signIn with valid credentials succeeds', () async {
      final success = await authProvider.signIn('demouser', 'demouser');

      expect(success, true);
      expect(authProvider.isAuthenticated, true);
      expect(authProvider.currentUser?.username, 'demouser');
      expect(authProvider.errorMessage, isNull);
    });

    test('signIn with invalid credentials fails', () async {
      final success = await authProvider.signIn('wronguser', 'wrongpass');

      expect(success, false);
      expect(authProvider.isAuthenticated, false);
      expect(authProvider.errorMessage, isNotNull);
    });

    test('signUp creates user', () async {
      final success = await authProvider.signUp(
        username: 'newuser',
        password: 'password123',
        email: 'newuser@example.com',
        fullName: 'New User',
      );

      expect(success, true);
      expect(authProvider.isAuthenticated, true);
      expect(authProvider.currentUser?.username, 'newuser');
    });

    test('signOut clears session', () async {
      await authProvider.signIn('demouser', 'demouser');
      expect(authProvider.isAuthenticated, true);

      await authProvider.signOut();

      expect(authProvider.isAuthenticated, false);
      expect(authProvider.currentUser, isNull);
    });
  });
}
