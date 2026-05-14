import 'routine_day_model.dart';

// === Tutorial Step ===
class TutorialStep {
  final int order;
  final String titleKey;
  final String descriptionKey;
  final int? durationMinutes;

  const TutorialStep({
    required this.order,
    required this.titleKey,
    required this.descriptionKey,
    this.durationMinutes,
  });
}

// === Tutorial Model ===
class TutorialModel {
  final String id;
  final TreatmentType? treatmentType;
  final String titleKey;
  final String descriptionKey;
  final String iconEmoji;
  final List<TutorialStep> steps;
  final int totalDurationMinutes;
  final List<String> tipKeys;
  final List<String> productKeys;

  const TutorialModel({
    required this.id,
    this.treatmentType,
    required this.titleKey,
    required this.descriptionKey,
    required this.iconEmoji,
    required this.steps,
    required this.totalDurationMinutes,
    required this.tipKeys,
    required this.productKeys,
  });
}
