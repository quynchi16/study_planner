import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  int _defaultDuration = 60;
  bool _notificationsEnabled = true;

  ThemeMode get themeMode => _themeMode;
  int get defaultDuration => _defaultDuration;
  bool get notificationsEnabled => _notificationsEnabled;

  void setThemeMode(ThemeMode value) {
    if (_themeMode == value) return;

    _themeMode = value;
    notifyListeners();
  }

  void setDefaultDuration(int value) {
    if (value <= 0 || _defaultDuration == value) return;

    _defaultDuration = value;
    notifyListeners();
  }

  void setNotificationsEnabled(bool value) {
    if (_notificationsEnabled == value) return;

    _notificationsEnabled = value;
    notifyListeners();
  }
}