import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

/// Authentication Service
/// 
/// NOTE: Network request implementation - This service handles authentication
/// operations. Currently using local authentication with default credentials.
/// TODO: Implement actual backend API integration for production use.
class AuthService {
  // NOTE: Placeholder API URL - update with actual backend
  // static const String _baseUrl = 'https://api.example.com';
  
  /// Sign in with username and password
  /// 
  /// NOTE: Network request - This would typically make a POST request to /auth/login endpoint
  /// TODO: Replace with actual API call when backend is available
  Future<UserModel?> signIn(String username, String password) async {
    try {
      // NOTE: Network request simulation - In production, this should be:
      // final response = await http.post(
      //   Uri.parse('$_baseUrl/auth/login'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: jsonEncode({'username': username, 'password': password}),
      // );
      
      // Using default demo credentials for now
      if (username == 'demouser' && password == 'demouser') {
        return UserModel(
          id: '1',
          username: 'demouser',
          email: 'demouser@example.com',
          fullName: 'Demo User',
          createdAt: DateTime.now(),
        );
      }
      
      // Return null for invalid credentials
      return null;
    } catch (e) {
      print('[AuthService] Sign in error: $e');
      return null;
    }
  }

  /// Sign up with user details
  /// 
  /// NOTE: Network request - This would typically make a POST request to /auth/register endpoint
  /// TODO: Replace with actual API call when backend is available
  Future<UserModel?> signUp({
    required String username,
    required String password,
    required String email,
    String? fullName,
  }) async {
    try {
      // NOTE: Network request simulation - In production, this should be:
      // final response = await http.post(
      //   Uri.parse('$_baseUrl/auth/register'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: jsonEncode({
      //     'username': username,
      //     'password': password,
      //     'email': email,
      //     'full_name': fullName,
      //   }),
      // );
      
      // Simulate successful registration
      return UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        username: username,
        email: email,
        fullName: fullName,
        createdAt: DateTime.now(),
      );
    } catch (e) {
      print('[AuthService] Sign up error: $e');
      return null;
    }
  }

  /// Save session to local storage
  /// 
  /// SESSION CACHE: This method caches user session data locally using SharedPreferences.
  /// Cached data includes: user details, authentication token, and session timestamp.
  /// This allows the app to maintain login state across app restarts.
  Future<void> saveSession(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = jsonEncode(user.toJson());
    
    await prefs.setString('user_session', userJson);
    await prefs.setBool('is_logged_in', true);
    await prefs.setString('session_timestamp', DateTime.now().toIso8601String());
    
    print('[AuthService] Session saved for user: ${user.username}');
  }

  /// Get cached session
  /// 
  /// SESSION CACHE: Retrieves cached session data from SharedPreferences.
  /// Returns null if no valid session exists.
  Future<UserModel?> getCachedSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
      
      if (!isLoggedIn) {
        print('[AuthService] No active session found');
        return null;
      }
      
      final userJson = prefs.getString('user_session');
      if (userJson != null) {
        final user = UserModel.fromJson(jsonDecode(userJson));
        print('[AuthService] Session restored for user: ${user.username}');
        return user;
      }
      
      return null;
    } catch (e) {
      print('[AuthService] Error retrieving session: $e');
      return null;
    }
  }

  /// Clear session (logout)
  /// 
  /// SESSION CACHE: Clears all cached session data from SharedPreferences.
  /// This effectively logs out the user and removes all locally stored auth data.
  Future<void> clearSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_session');
      await prefs.remove('is_logged_in');
      await prefs.remove('session_timestamp');
      
      print('[AuthService] Session cleared');
    } catch (e) {
      print('[AuthService] Error clearing session: $e');
    }
  }

  /// Check if user is currently logged in
  /// 
  /// SESSION CACHE: Checks the cached login state in SharedPreferences.
  Future<bool> isLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('is_logged_in') ?? false;
    } catch (e) {
      print('[AuthService] Error checking login status: $e');
      return false;
    }
  }
}
