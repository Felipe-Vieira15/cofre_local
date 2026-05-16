import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService extends ChangeNotifier {
  final SharedPreferences _prefs;

  SettingsService(this._prefs);

  static const _themeKey = 'isDarkMode';
  static const _languageKey = 'languageCode';
  static const _notificationsKey = 'notificationsEnabled';

  bool get isDarkMode => _prefs.getBool(_themeKey) ?? false;
  String get languageCode => _prefs.getString(_languageKey) ?? 'pt';
  bool get notificationsEnabled => _prefs.getBool(_notificationsKey) ?? true;

  Future<void> toggleTheme(bool value) async {
    await _prefs.setBool(_themeKey, value);
    notifyListeners();
  }

  Future<void> setLanguage(String value) async {
    await _prefs.setString(_languageKey, value);
    notifyListeners();
  }

  Future<void> toggleNotifications(bool value) async {
    await _prefs.setBool(_notificationsKey, value);
    notifyListeners();
  }
}