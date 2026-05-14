import 'hair_profile_model.dart';

// === Profile Field affected by the test ===
enum HairTestField { porosity, elasticity, oiliness, hydrationNeed }

// === Result Value ===
// Holds the new value to apply to the profile, typed per field.
class HairTestResultValue {
  final Porosity? porosity;
  final Elasticity? elasticity;
  final Oiliness? oiliness;
  final DamageLevel? damageLevel;

  const HairTestResultValue({
    this.porosity,
    this.elasticity,
    this.oiliness,
    this.damageLevel,
  });
}

// === Test Result Option (one possible outcome the user picks) ===
class HairTestResult {
  final String id;
  final String title;
  final String description;
  final String recommendation;
  final HairTestResultValue value;

  const HairTestResult({
    required this.id,
    required this.title,
    required this.description,
    required this.recommendation,
    required this.value,
  });
}

// === Hair Test ===
class HairTestModel {
  final String id;
  final HairTestField field;
  final String title;
  final String shortDescription;
  final String iconEmoji;
  final int durationMinutes;
  final List<String> materials;
  final List<String> steps;
  final String resultPrompt;
  final List<HairTestResult> results;

  const HairTestModel({
    required this.id,
    required this.field,
    required this.title,
    required this.shortDescription,
    required this.iconEmoji,
    required this.durationMinutes,
    required this.materials,
    required this.steps,
    required this.resultPrompt,
    required this.results,
  });
}
