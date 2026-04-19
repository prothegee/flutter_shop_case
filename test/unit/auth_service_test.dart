import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_shop_case/services/auth_service.dart';

void main() {
  group('AuthService', () {
    late AuthService authService;

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      authService = AuthService();
    });

    test('signIn with valid demo credentials returns user', () async {
      final user = await authService.signIn('demouser', 'demouser');

      expect(user, isNotNull);
      expect(user?.username, 'demouser');
      expect(user?.email, 'demouser@example.com');
    });

    test('signIn with invalid credentials returns null', () async {
      final user = await authService.signIn('wronguser', 'wrongpass');

      expect(user, isNull);
    });

    test('signIn with wrong password returns null', () async {
      final user = await authService.signIn('demouser', 'wrongpass');

      expect(user, isNull);
    });

    test('signUp returns new user', () async {
      final user = await authService.signUp(
        username: 'newuser',
        password: 'password123',
        email: 'newuser@example.com',
        fullName: 'New User',
      );

      expect(user, isNotNull);
      expect(user?.username, 'newuser');
      expect(user?.email, 'newuser@example.com');
      expect(user?.fullName, 'New User');
    });

    test('signUp without fullName returns user with null fullName', () async {
      final user = await authService.signUp(
        username: 'newuser2',
        password: 'password123',
        email: 'newuser2@example.com',
      );

      expect(user, isNotNull);
      expect(user?.fullName, isNull);
    });

    test('isLoggedIn returns false initially', () async {
      final loggedIn = await authService.isLoggedIn();

      expect(loggedIn, false);
    });

    test('saveSession and getCachedSession roundtrip', () async {
      final user = await authService.signIn('demouser', 'demouser');
      expect(user, isNotNull);

      await authService.saveSession(user!);

      final cached = await authService.getCachedSession();
      expect(cached, isNotNull);
      expect(cached?.username, 'demouser');
    });

    test('clearSession removes cached session', () async {
      final user = await authService.signIn('demouser', 'demouser');
      await authService.saveSession(user!);

      await authService.clearSession();

      final cached = await authService.getCachedSession();
      expect(cached, isNull);
    });
  });
}
