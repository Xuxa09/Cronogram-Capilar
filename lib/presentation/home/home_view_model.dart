import 'package:flutter/foundation.dart';
import '../../data/models/routine_day_model.dart';
import '../../data/services/storage_service.dart';

// === Home View Model ===
class HomeViewModel extends ChangeNotifier {
  final StorageService _storageService;

  HomeViewModel(this._storageService);

  // === Properties ===
  RoutineData? _routineData;
  RoutineData? get routineData => _routineData;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _hasLoadedOnce = false;
  bool get hasLoadedOnce => _hasLoadedOnce;

  bool _isTodayMarkedComplete = false;

  // === Lifecycle ===
  Future<void> loadData() async {
    if (!_hasLoadedOnce) {
      _isLoading = true;
      notifyListeners();
    }

    await Future.delayed(
      _hasLoadedOnce
          ? Duration.zero
          : const Duration(milliseconds: 600),
    );

    _routineData = _storageService.getRoutineData();
    _isTodayMarkedComplete = _storageService.isDayCompleted(DateTime.now());

    _isLoading = false;
    _hasLoadedOnce = true;
    notifyListeners();
  }

  // === Today Treatment ===
  RoutineDayModel? get todayTreatment {
    return _routineData?.getForDate(DateTime.now());
  }

  bool get isTodayCompleted {
    if (_isTodayMarkedComplete) return true;
    final today = todayTreatment;
    if (today == null) return false;
    return today.isCompleted || _storageService.isDayCompleted(today.date);
  }

  // === Week Progress ===
  ({int completed, int total}) get weekProgress {
    if (_routineData == null) return (completed: 0, total: 0);

    final now = DateTime.now();
    final weekday = now.weekday;
    final weekStart = now.subtract(Duration(days: weekday - 1));
    final normalizedStart = DateTime(
      weekStart.year,
      weekStart.month,
      weekStart.day,
    );

    final weekDays = _routineData!.getForWeek(normalizedStart);
    if (weekDays.isEmpty) return (completed: 0, total: 0);

    int completedCount = 0;
    for (final day in weekDays) {
      if (day.isCompleted || _storageService.isDayCompleted(day.date)) {
        completedCount++;
      }
    }

    return (completed: completedCount, total: weekDays.length);
  }

  // === Week Days (for dot indicators) ===
  List<({RoutineDayModel? day, bool isCompleted})> get weekDays {
    final now = DateTime.now();
    final weekday = now.weekday;
    final weekStart = now.subtract(Duration(days: weekday - 1));

    final result = <({RoutineDayModel? day, bool isCompleted})>[];

    for (int i = 0; i < 7; i++) {
      final date = DateTime(
        weekStart.year,
        weekStart.month,
        weekStart.day + i,
      );
      final dayModel = _routineData?.getForDate(date);
      final isComplete = dayModel != null &&
          (dayModel.isCompleted || _storageService.isDayCompleted(date));
      result.add((day: dayModel, isCompleted: isComplete));
    }

    return result;
  }

  // === Mark Today Complete ===
  Future<void> markTodayComplete() async {
    final today = todayTreatment;
    if (today == null || isTodayCompleted) return;

    await _storageService.markDayCompleted(today.date);
    _isTodayMarkedComplete = true;
    notifyListeners();
  }

  // === Unmark Today Complete ===
  Future<void> unmarkTodayComplete() async {
    final today = todayTreatment;
    if (today == null) return;

    await _storageService.unmarkDayCompleted(today.date);
    _isTodayMarkedComplete = false;
    notifyListeners();
  }

  // === Upcoming Days ===
  List<RoutineDayModel> get upcomingDays {
    if (_routineData == null) return [];

    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    return _routineData!.days
        .where((d) {
          final dn = DateTime(d.date.year, d.date.month, d.date.day);
          return !dn.isBefore(tomorrow);
        })
        .take(3)
        .toList();
  }
}
