import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  // Key used to store token in SharedPreferences
  static const _key = 'auth_token';

  // Save token to device storage
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, token);
  }

  // Read token from device storage
  // Returns null if no token saved
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  // Delete token — used on logout
  static Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
