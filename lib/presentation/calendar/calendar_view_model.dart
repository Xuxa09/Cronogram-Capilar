import 'package:flutter/foundation.dart';
import '../../data/models/routine_day_model.dart';
import '../../data/services/storage_service.dart';

// === Calendar View Model ===
class CalendarViewModel extends ChangeNotifier {
  final StorageService _storageService;

  CalendarViewModel(this._storageService);

  // === Properties ===
  RoutineData? _routineData;
  RoutineData? get routineData => _routineData;

  DateTime _focusedDay = DateTime.now();
  DateTime get focusedDay => _focusedDay;

  DateTime? _selectedDay;
  DateTime? get selectedDay => _selectedDay;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _hasLoadedOnce = false;
  bool get hasLoadedOnce => _hasLoadedOnce;

  // === Data Loading ===
  Future<void> loadData() async {
    if (!_hasLoadedOnce) {
      _isLoading = true;
      notifyListeners();
    }

    _routineData = _storageService.getRoutineData();

    // === Auto-select today on first load ===
    if (!_hasLoadedOnce) {
      final now = DateTime.now();
      _selectedDay = DateTime(now.year, now.month, now.day);
      _focusedDay = _selectedDay!;
    }

    _isLoading = false;
    _hasLoadedOnce = true;
    notifyListeners();
  }

  // === Treatment Lookup ===
  TreatmentType? getTreatmentForDay(DateTime date) {
    if (_routineData == null) return null;
    final day = _routineData!.getForDate(date);
    return day?.treatment;
  }

  // === Completion Check ===
  bool isDayCompleted(DateTime date) {
    return _storageService.isDayCompleted(date);
  }

  // === Day Selection ===
  void selectDay(DateTime day) {
    _selectedDay = day;
    _focusedDay = day;
    notifyListeners();
  }

  // === Focused Day Update ===
  void updateFocusedDay(DateTime day) {
    _focusedDay = day;
    notifyListeners();
  }

  // === Selected Day Treatment ===
  RoutineDayModel? get selectedDayTreatment {
    if (_selectedDay == null || _routineData == null) return null;
    return _routineData!.getForDate(_selectedDay!);
  }

  // === Mark Day Completed ===
  Future<void> markDayCompleted(DateTime date) async {
    await _storageService.markDayCompleted(date);
    notifyListeners();
  }

  // === Unmark Day Completed ===
  Future<void> unmarkDayCompleted(DateTime date) async {
    await _storageService.unmarkDayCompleted(date);
    notifyListeners();
  }

  // === Move Procedure to a New Date ===
  Future<void> moveProcedure(DateTime oldDate, DateTime newDate) async {
    if (_routineData == null) return;
    final updated = _routineData!.moveDay(oldDate, newDate);
    _routineData = updated;
    await _storageService.saveRoutineData(updated);
    _selectedDay = DateTime(newDate.year, newDate.month, newDate.day);
    _focusedDay = _selectedDay!;
    notifyListeners();
  }

  // === Get Missed Procedures (past days with treatment, not completed, not dismissed) ===
  List<RoutineDayModel> getMissedProcedures() {
    if (_routineData == null) return [];
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _routineData!.days.where((d) {
      final dn = DateTime(d.date.year, d.date.month, d.date.day);
      return dn.isBefore(today) &&
          !_storageService.isDayCompleted(d.date) &&
          !_storageService.isMissedDayDismissed(d.date);
    }).toList();
  }

  // === Reschedule All Missed Procedures to Next Available Days ===
  Future<void> rescheduleMissedProcedures() async {
    if (_routineData == null) return;
    final missed = getMissedProcedures();
    if (missed.isEmpty) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Find next free dates (no treatment yet)
    final usedDates = _routineData!.days
        .where((d) {
          final dn = DateTime(d.date.year, d.date.month, d.date.day);
          return !dn.isBefore(today);
        })
        .map((d) => DateTime(d.date.year, d.date.month, d.date.day))
        .toSet();

    var data = _routineData!;
    var cursor = today;

    for (final m in missed) {
      while (usedDates.contains(cursor)) {
        cursor = cursor.add(const Duration(days: 1));
      }
      data = data.moveDay(m.date, cursor);
      usedDates.add(cursor);
      cursor = cursor.add(const Duration(days: 1));
    }

    _routineData = data;
    await _storageService.saveRoutineData(data);
    notifyListeners();
  }

  // === Dismiss All Missed (acknowledge without marking completed) ===
  // Keeps the missed state in storage — just stops the dialog from prompting again.
  Future<void> dismissAllMissed() async {
    final missed = getMissedProcedures();
    for (final m in missed) {
      await _storageService.dismissMissedDay(m.date);
    }
    notifyListeners();
  }
}
