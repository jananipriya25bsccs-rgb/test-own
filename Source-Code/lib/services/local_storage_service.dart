import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Low-level offline-first JSON persistence backed by [SharedPreferences].
class LocalStorageService {
  LocalStorageService(this._preferences);

  final SharedPreferences _preferences;

  static const String userKey = 'tiny_authors_user_v1';
  static const String storiesKey = 'tiny_authors_stories_v1';
  static const String ebooksKey = 'tiny_authors_ebooks_v1';

  static Future<LocalStorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorageService(prefs);
  }

  /// Reads and decodes a JSON object map, returning `null` if missing or invalid.
  Map<String, dynamic>? readJsonMap(String key) {
    final raw = _preferences.getString(key);
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return null;
    } on FormatException {
      return null;
    }
  }

  /// Reads and decodes a JSON list of object maps, returning `null` if missing or invalid.
  List<Map<String, dynamic>>? readJsonList(String key) {
    final raw = _preferences.getString(key);
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.whereType<Map<String, dynamic>>().toList();
      }
      return null;
    } on FormatException {
      return null;
    }
  }

  Future<bool> writeJson(String key, Object value) {
    return _preferences.setString(key, jsonEncode(value));
  }

  bool containsKey(String key) => _preferences.containsKey(key);

  Future<bool> remove(String key) => _preferences.remove(key);
}
