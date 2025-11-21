import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static SharedPreferences? _preferences;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static SharedPreferences get instance {
    if (_preferences == null) {
      throw Exception(
          'LocalStorageService not initialized. Call init() first.');
    }
    return _preferences!;
  }

  static Future<bool> saveString(String key, String value) async {
    return await instance.setString(key, value);
  }

  static String? getString(String key) {
    return instance.getString(key);
  }

  static Future<bool> remove(String key) async {
    return await instance.remove(key);
  }
// ... (rest of the service as in reference) ...
}
