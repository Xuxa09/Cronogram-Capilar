import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/storage_keys.dart';
import '../models/hair_profile_model.dart';
import '../models/routine_day_model.dart';

// === Storage Service ===
class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  // === Onboarding ===
  bool get hasCompletedOnboarding =>
      _prefs.getBool(StorageKeys.hasCompletedOnboarding) ?? false;

  Future<void> setOnboardingCompleted() =>
      _prefs.setBool(StorageKeys.hasCompletedOnboarding, true);

  // === Quiz ===
  bool get hasCompletedQuiz =>
      _prefs.getBool(StorageKeys.hasCompletedQuiz) ?? false;

  Future<void> setQuizCompleted() =>
      _prefs.setBool(StorageKeys.hasCompletedQuiz, true);

  // === Hair Profile ===
  HairProfileModel? getHairProfile() {
    final json = _prefs.getString(StorageKeys.hairProfile);
    if (json == null) return null;
    return HairProfileModel.fromJsonString(json);
  }

  Future<void> saveHairProfile(HairProfileModel profile) =>
      _prefs.setString(StorageKeys.hairProfile, profile.toJsonString());

  // === Routine ===
  RoutineData? getRoutineData() {
    final json = _prefs.getString(StorageKeys.routineData);
    if (json == null) return null;
    return RoutineData.fromJsonString(json);
  }

  Future<void> saveRoutineData(RoutineData data) =>
      _prefs.setString(StorageKeys.routineData, data.toJsonString());

  // === Completed Days ===
  Set<String> getCompletedDays() {
    final list = _prefs.getStringList(StorageKeys.completedDays) ?? [];
    return list.toSet();
  }

  Future<void> markDayCompleted(DateTime date) {
    final key = _dateKey(date);
    final current = getCompletedDays();
    current.add(key);
    return _prefs.setStringList(StorageKeys.completedDays, current.toList());
  }

  Future<void> unmarkDayCompleted(DateTime date) {
    final key = _dateKey(date);
    final current = getCompletedDays();
    current.remove(key);
    return _prefs.setStringList(StorageKeys.completedDays, current.toList());
  }

  bool isDayCompleted(DateTime date) {
    return getCompletedDays().contains(_dateKey(date));
  }

  // === Dismissed Missed Days ===
  // Days the user acknowledged as missed but doesn't want reschedule prompts for.
  // These stay "missed" in stats but are filtered from the missed-procedures dialog.
  Set<String> getDismissedMissedDays() {
    final list = _prefs.getStringList(StorageKeys.dismissedMissedDays) ?? [];
    return list.toSet();
  }

  Future<void> dismissMissedDay(DateTime date) {
    final key = _dateKey(date);
    final current = getDismissedMissedDays();
    current.add(key);
    return _prefs.setStringList(
      StorageKeys.dismissedMissedDays,
      current.toList(),
    );
  }

  bool isMissedDayDismissed(DateTime date) {
    return getDismissedMissedDays().contains(_dateKey(date));
  }

  String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  // === Theme ===
  String? get themeMode => _prefs.getString(StorageKeys.themeMode);
  Future<void> setThemeMode(String mode) =>
      _prefs.setString(StorageKeys.themeMode, mode);

  // === Language ===
  String? get languageCode => _prefs.getString(StorageKeys.languageCode);
  Future<void> setLanguageCode(String code) =>
      _prefs.setString(StorageKeys.languageCode, code);

  // === Notifications ===
  bool get notificationsEnabled =>
      _prefs.getBool(StorageKeys.notificationsEnabled) ?? true;
  Future<void> setNotificationsEnabled(bool enabled) =>
      _prefs.setBool(StorageKeys.notificationsEnabled, enabled);

  // === Clear All ===
  Future<void> clearQuizData() async {
    await _prefs.remove(StorageKeys.hasCompletedQuiz);
    await _prefs.remove(StorageKeys.hairProfile);
    await _prefs.remove(StorageKeys.routineData);
    await _prefs.remove(StorageKeys.completedDays);
    await _prefs.remove(StorageKeys.dismissedMissedDays);
  }
}
