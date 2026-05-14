import 'dart:convert';

// === Enums ===
enum HairType { straight, wavy, curly, coily }

enum Oiliness { oily, normal, dry }

enum DamageLevel { none, light, heavy }

enum ChemicalLevel { none, light, heavy }

enum HairGoal { hydrate, nourish, reconstruct, antiFrizz, growth }

enum HeatUsage { never, sometimes, always }

enum Porosity { low, medium, high }

enum Elasticity { good, low, fragile }

// === Hair Profile Model ===
class HairProfileModel {
  final HairType hairType;
  final Oiliness oiliness;
  final DamageLevel damageLevel;
  final ChemicalLevel chemicalLevel;
  final HairGoal goal;
  final int washFrequency;
  final HeatUsage heatUsage;
  final Porosity? porosity;
  final Elasticity? elasticity;

  const HairProfileModel({
    required this.hairType,
    required this.oiliness,
    required this.damageLevel,
    required this.chemicalLevel,
    required this.goal,
    required this.washFrequency,
    required this.heatUsage,
    this.porosity,
    this.elasticity,
  });

  // === Copy With ===
  HairProfileModel copyWith({
    HairType? hairType,
    Oiliness? oiliness,
    DamageLevel? damageLevel,
    ChemicalLevel? chemicalLevel,
    HairGoal? goal,
    int? washFrequency,
    HeatUsage? heatUsage,
    Porosity? porosity,
    Elasticity? elasticity,
  }) {
    return HairProfileModel(
      hairType: hairType ?? this.hairType,
      oiliness: oiliness ?? this.oiliness,
      damageLevel: damageLevel ?? this.damageLevel,
      chemicalLevel: chemicalLevel ?? this.chemicalLevel,
      goal: goal ?? this.goal,
      washFrequency: washFrequency ?? this.washFrequency,
      heatUsage: heatUsage ?? this.heatUsage,
      porosity: porosity ?? this.porosity,
      elasticity: elasticity ?? this.elasticity,
    );
  }

  // === JSON ===
  Map<String, dynamic> toJson() => {
        'hairType': hairType.index,
        'oiliness': oiliness.index,
        'damageLevel': damageLevel.index,
        'chemicalLevel': chemicalLevel.index,
        'goal': goal.index,
        'washFrequency': washFrequency,
        'heatUsage': heatUsage.index,
        'porosity': porosity?.index,
        'elasticity': elasticity?.index,
      };

  factory HairProfileModel.fromJson(Map<String, dynamic> json) {
    return HairProfileModel(
      hairType: HairType.values[json['hairType'] as int],
      oiliness: Oiliness.values[json['oiliness'] as int],
      damageLevel: DamageLevel.values[json['damageLevel'] as int],
      chemicalLevel: ChemicalLevel.values[json['chemicalLevel'] as int],
      goal: HairGoal.values[json['goal'] as int],
      washFrequency: json['washFrequency'] as int,
      heatUsage: HeatUsage.values[json['heatUsage'] as int],
      porosity: json['porosity'] != null
          ? Porosity.values[json['porosity'] as int]
          : null,
      elasticity: json['elasticity'] != null
          ? Elasticity.values[json['elasticity'] as int]
          : null,
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory HairProfileModel.fromJsonString(String source) {
    return HairProfileModel.fromJson(
      jsonDecode(source) as Map<String, dynamic>,
    );
  }
}
