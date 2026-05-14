import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../core/l10n/app_localizations.dart';
import '../../data/services/storage_service.dart';

// === Settings View Model ===
class SettingsViewModel extends ChangeNotifier {
  final StorageService _storage;

  SettingsViewModel(this._storage) {
    _loadSettings();
  }

  // === Properties ===
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  Locale? _locale;
  Locale? get locale => _locale;

  bool _notificationsEnabled = true;
  bool get notificationsEnabled => _notificationsEnabled;

  // === Load ===
  void _loadSettings() {
    final themeStr = _storage.themeMode;
    if (themeStr != null) {
      _themeMode = ThemeMode.values.firstWhere(
        (e) => e.name == themeStr,
        orElse: () => ThemeMode.system,
      );
    }

    _locale = _resolveInitialLocale();

    _notificationsEnabled = _storage.notificationsEnabled;
  }

  // === Actions ===
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _storage.setThemeMode(mode.name);
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    await _storage.setLanguageCode(locale.languageCode);
    notifyListeners();
  }

  Future<void> toggleNotifications(bool enabled) async {
    _notificationsEnabled = enabled;
    await _storage.setNotificationsEnabled(enabled);
    notifyListeners();
  }

  // === Locale Resolution ===
  // Order of precedence:
  // 1. User's saved choice (SharedPreferences)
  // 2. Device language, if supported
  // 3. Fallback to 'en'
  Locale _resolveInitialLocale() {
    final savedCode = _storage.languageCode;
    if (savedCode != null) return Locale(savedCode);

    final supportedCodes =
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    final systemLang = ui.PlatformDispatcher.instance.locale.languageCode;
    if (supportedCodes.contains(systemLang)) return Locale(systemLang);

    return const Locale('en');
  }
}
