import 'dart:convert';
import 'package:flutter/material.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';

// === Treatment Type ===
enum TreatmentType {
  hydration,
  nutrition,
  reconstruction;

  Color get color {
    switch (this) {
      case TreatmentType.hydration:
        return AppColors.hydration;
      case TreatmentType.nutrition:
        return AppColors.nutrition;
      case TreatmentType.reconstruction:
        return AppColors.reconstruction;
    }
  }

  IconData get icon {
    switch (this) {
      case TreatmentType.hydration:
        return Icons.water_drop_rounded;
      case TreatmentType.nutrition:
        return Icons.spa_rounded;
      case TreatmentType.reconstruction:
        return Icons.shield_rounded;
    }
  }

  String localizedName(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    switch (this) {
      case TreatmentType.hydration:
        return l10n.hydration;
      case TreatmentType.nutrition:
        return l10n.nutrition;
      case TreatmentType.reconstruction:
        return l10n.reconstruction;
    }
  }
}

// === Routine Day Model ===
class RoutineDayModel {
  final DateTime date;
  final TreatmentType treatment;
  final bool isCompleted;

  const RoutineDayModel({
    required this.date,
    required this.treatment,
    this.isCompleted = false,
  });

  RoutineDayModel copyWith({bool? isCompleted}) {
    return RoutineDayModel(
      date: date,
      treatment: treatment,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  // === JSON ===
  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'treatment': treatment.index,
        'isCompleted': isCompleted,
      };

  factory RoutineDayModel.fromJson(Map<String, dynamic> json) {
    return RoutineDayModel(
      date: DateTime.parse(json['date'] as String),
      treatment: TreatmentType.values[json['treatment'] as int],
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}

// === Routine Data (full schedule) ===
class RoutineData {
  final List<RoutineDayModel> days;

  const RoutineData({required this.days});

  String toJsonString() =>
      jsonEncode(days.map((d) => d.toJson()).toList());

  factory RoutineData.fromJsonString(String source) {
    final list = jsonDecode(source) as List;
    return RoutineData(
      days: list
          .map((e) => RoutineDayModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  RoutineDayModel? getForDate(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    for (final day in days) {
      final dayNormalized = DateTime(day.date.year, day.date.month, day.date.day);
      if (dayNormalized == normalized) return day;
    }
    return null;
  }

  List<RoutineDayModel> getForWeek(DateTime weekStart) {
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    final end = start.add(const Duration(days: 7));
    return days.where((d) {
      final dn = DateTime(d.date.year, d.date.month, d.date.day);
      return !dn.isBefore(start) && dn.isBefore(end);
    }).toList();
  }

  // === Move a treatment from oldDate to newDate ===
  RoutineData moveDay(DateTime oldDate, DateTime newDate) {
    final oldNormalized = DateTime(oldDate.year, oldDate.month, oldDate.day);
    final newNormalized = DateTime(newDate.year, newDate.month, newDate.day);
    final updated = days.map((d) {
      final dn = DateTime(d.date.year, d.date.month, d.date.day);
      if (dn == oldNormalized) {
        return RoutineDayModel(
          date: newNormalized,
          treatment: d.treatment,
          isCompleted: d.isCompleted,
        );
      }
      return d;
    }).toList();
    // Sort by date
    updated.sort((a, b) => a.date.compareTo(b.date));
    return RoutineData(days: updated);
  }
}
