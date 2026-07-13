import 'package:flutter/material.dart';
import 'package:study_planner/services/local_storage_service.dart';

class LocaleProvider extends ChangeNotifier {
  LocaleProvider({LocalStorageService? localStorageService})
    : _localStorageService = localStorageService ?? LocalStorageService() {
    load();
  }

  static const String _localeCodeKey = 'locale_code';

  final LocalStorageService _localStorageService;
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  Future<void> load() async {
    final String? localeCode = await _localStorageService.getString(
      _localeCodeKey,
    );
    if (localeCode == null || localeCode.isEmpty) {
      return;
    }

    _locale = Locale(localeCode);
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale.languageCode == locale.languageCode) {
      return;
    }

    _locale = locale;
    notifyListeners();
    await _localStorageService.setString(_localeCodeKey, locale.languageCode);
  }
}
