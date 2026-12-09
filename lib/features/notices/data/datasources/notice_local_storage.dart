import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/const/app_constants.dart';

/// Persists notice read/unread flags locally so read state survives app restarts.
class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const String _storageKey = AppConstants.readFlagsStorageKey;

  final SharedPreferences _prefs;

  Map<String, bool> loadReadFlags() {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return <String, bool>{};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return <String, bool>{};
      return decoded.map((key, value) => MapEntry(key, value == true));
    } on FormatException {
      return <String, bool>{};
    }
  }

  Future<void> saveReadFlag({
    required String noticeId,
    required bool isRead,
  }) async {
    final flags = loadReadFlags();
    flags[noticeId] = isRead;
    await _prefs.setString(_storageKey, jsonEncode(flags));
  }

  Future<void> saveMultipleReadFlags(Map<String, bool> updates) async {
    final flags = loadReadFlags()..addAll(updates);
    await _prefs.setString(_storageKey, jsonEncode(flags));
  }

  Future<void> clearAll() async {
    await _prefs.remove(_storageKey);
  }
}
