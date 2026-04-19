import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/services.dart';

/// Auth Provider - Manages authentication state
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;

  /// Initialize - check for cached session
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentUser = await _authService.getCachedSession();
    } catch (e) {
      print('[AuthProvider] Init error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Sign in with credentials
  /// 
  /// NOTE: Network request - This calls the auth service which would typically
  /// make an API call to authenticate the user.
  Future<bool> signIn(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.signIn(username, password);
      
      if (user != null) {
        _currentUser = user;
        await _authService.saveSession(user);
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Invalid username or password';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Sign in failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Sign up with user details
  /// 
  /// NOTE: Network request - This calls the auth service which would typically
  /// make an API call to register a new user.
  Future<bool> signUp({
    required String username,
    required String password,
    required String email,
    String? fullName,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.signUp(
        username: username,
        password: password,
        email: email,
        fullName: fullName,
      );

      if (user != null) {
        _currentUser = user;
        await _authService.saveSession(user);
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Sign up failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Sign up failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Sign out - clear session
  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authService.clearSession();
      _currentUser = null;
      _errorMessage = null;
    } catch (e) {
      print('[AuthProvider] Sign out error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
