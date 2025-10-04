import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_settings.dart';
import '../../core/constants/app_constants.dart';

class LocalStorageService {
  static LocalStorageService? _instance;
  static SharedPreferences? _preferences;

  static Future<LocalStorageService> getInstance() async {
    _instance ??= LocalStorageService();
    _preferences ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  // User Settings
  Future<UserSettings> getUserSettings() async {
    final jsonString = _preferences?.getString(AppConstants.settingsStorageKey);
    if (jsonString != null) {
      try {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return UserSettings.fromJson(json);
      } catch (e) {
        // Return default settings if parsing fails
        return const UserSettings();
      }
    }
    return const UserSettings();
  }

  Future<bool> saveUserSettings(UserSettings settings) async {
    try {
      final jsonString = jsonEncode(settings.toJson());
      return await _preferences!.setString(
        AppConstants.settingsStorageKey,
        jsonString,
      );
    } catch (e) {
      return false;
    }
  }

  // API Keys
  Future<Map<String, String>> getApiKeys() async {
    final jsonString = _preferences?.getString(AppConstants.apiKeysStorageKey);
    if (jsonString != null) {
      try {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return json.map((key, value) => MapEntry(key, value.toString()));
      } catch (e) {
        return {};
      }
    }
    return {};
  }

  Future<bool> saveApiKeys(Map<String, String> apiKeys) async {
    try {
      final jsonString = jsonEncode(apiKeys);
      return await _preferences!.setString(
        AppConstants.apiKeysStorageKey,
        jsonString,
      );
    } catch (e) {
      return false;
    }
  }

  Future<String?> getApiKey(String modelId) async {
    final apiKeys = await getApiKeys();
    return apiKeys[modelId];
  }

  Future<bool> saveApiKey(String modelId, String apiKey) async {
    final apiKeys = await getApiKeys();
    apiKeys[modelId] = apiKey;
    return await saveApiKeys(apiKeys);
  }

  Future<bool> deleteApiKey(String modelId) async {
    final apiKeys = await getApiKeys();
    apiKeys.remove(modelId);
    return await saveApiKeys(apiKeys);
  }

  // Theme Mode
  Future<String?> getThemeMode() async {
    return _preferences?.getString(AppConstants.themeStorageKey);
  }

  Future<bool> saveThemeMode(String themeMode) async {
    return await _preferences!.setString(
      AppConstants.themeStorageKey,
      themeMode,
    );
  }

  // Generic Methods
  Future<bool> setString(String key, String value) async {
    return await _preferences!.setString(key, value);
  }

  Future<String?> getString(String key) async {
    return _preferences?.getString(key);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _preferences!.setBool(key, value);
  }

  Future<bool?> getBool(String key) async {
    return _preferences?.getBool(key);
  }

  Future<bool> setInt(String key, int value) async {
    return await _preferences!.setInt(key, value);
  }

  Future<int?> getInt(String key) async {
    return _preferences?.getInt(key);
  }

  Future<bool> setDouble(String key, double value) async {
    return await _preferences!.setDouble(key, value);
  }

  Future<double?> getDouble(String key) async {
    return _preferences?.getDouble(key);
  }

  Future<bool> remove(String key) async {
    return await _preferences!.remove(key);
  }

  Future<bool> clear() async {
    return await _preferences!.clear();
  }

  bool containsKey(String key) {
    return _preferences!.containsKey(key);
  }
}
