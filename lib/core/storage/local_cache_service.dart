import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localCacheServiceProvider = Provider<LocalCacheService>((ref) {
  throw UnimplementedError('localCacheServiceProvider must be overridden in ProviderScope');
});

class LocalCacheService {
  final SharedPreferences _prefs;

  LocalCacheService(this._prefs);

  Future<void> saveCache(String key, dynamic data) async {
    final jsonString = json.encode(data);
    await _prefs.setString(key, jsonString);
  }

  dynamic getCache(String key) {
    final jsonString = _prefs.getString(key);
    if (jsonString != null) {
      return json.decode(jsonString);
    }
    return null;
  }

  Future<void> clearCache() async {
    // Retain settings if needed, but clear all data cache
    final keys = _prefs.getKeys();
    for (String key in keys) {
      // Avoid deleting important tokens if they were accidentally saved here,
      // but in our app tokens are in secure_storage.
      await _prefs.remove(key);
    }
  }
}
