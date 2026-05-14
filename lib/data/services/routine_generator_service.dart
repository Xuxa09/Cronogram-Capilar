import '../models/hair_profile_model.dart';
import '../models/routine_day_model.dart';

// === Schedule Pattern ===
class SchedulePattern {
  final String id;
  final List<int> washDays; // weekday offsets, 0=Monday

  const SchedulePattern({required this.id, required this.washDays});
}

// === Routine Generator Service ===
class RoutineGeneratorService {
  // === Generate Routine with custom day pattern ===
  RoutineData generate(
    HairProfileModel profile, {
    int weeks = 8,
    List<int>? washDays,
  }) {
    final weights = _calculateWeights(profile);
    final sequence = _buildSequence(weights, profile.washFrequency);
    final days = <RoutineDayModel>[];

    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final start = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);

    final pattern = washDays ?? getPatternOptions(profile.washFrequency).first.washDays;

    for (int week = 0; week < weeks; week++) {
      final weekStart = start.add(Duration(days: week * 7));
      for (int i = 0; i < pattern.length; i++) {
        final dayOffset = pattern[i];
        final date = weekStart.add(Duration(days: dayOffset));
        final seqIndex = (week * pattern.length + i) % sequence.length;
        days.add(RoutineDayModel(
          date: date,
          treatment: sequence[seqIndex],
        ));
      }
    }

    return RoutineData(days: days);
  }

  // === Calculate Weights ===
  Map<TreatmentType, double> _calculateWeights(HairProfileModel profile) {
    double hydration = 50;
    double nutrition = 30;
    double reconstruction = 20;

    // === Damage adjustments ===
    if (profile.damageLevel == DamageLevel.heavy) {
      reconstruction += 15;
      hydration -= 10;
    } else if (profile.damageLevel == DamageLevel.light) {
      reconstruction += 5;
    }

    // === Oiliness adjustments ===
    if (profile.oiliness == Oiliness.dry) {
      hydration += 10;
      nutrition += 5;
    } else if (profile.oiliness == Oiliness.oily) {
      nutrition -= 10;
      hydration += 10;
    }

    // === Chemical adjustments ===
    if (profile.chemicalLevel != ChemicalLevel.none) {
      reconstruction += 10;
    }

    // === Heat adjustments ===
    if (profile.heatUsage == HeatUsage.always) {
      reconstruction += 10;
    }

    // === Goal adjustments ===
    switch (profile.goal) {
      case HairGoal.hydrate:
        hydration += 10;
        break;
      case HairGoal.nourish:
        nutrition += 10;
        break;
      case HairGoal.reconstruct:
        reconstruction += 10;
        break;
      case HairGoal.antiFrizz:
        hydration += 5;
        nutrition += 5;
        break;
      case HairGoal.growth:
        hydration += 5;
        nutrition += 5;
        break;
    }

    // === Normalize ===
    final total = hydration + nutrition + reconstruction;
    return {
      TreatmentType.hydration: hydration / total,
      TreatmentType.nutrition: nutrition / total,
      TreatmentType.reconstruction: reconstruction / total,
    };
  }

  // === Build Treatment Sequence ===
  List<TreatmentType> _buildSequence(
    Map<TreatmentType, double> weights,
    int washFrequency,
  ) {
    final cycleLength = washFrequency * 2;
    final sequence = <TreatmentType>[];

    final hydrationCount =
        (weights[TreatmentType.hydration]! * cycleLength).round();
    final nutritionCount =
        (weights[TreatmentType.nutrition]! * cycleLength).round();
    final reconstructionCount =
        cycleLength - hydrationCount - nutritionCount;

    final pool = <TreatmentType>[
      ...List.filled(hydrationCount, TreatmentType.hydration),
      ...List.filled(nutritionCount, TreatmentType.nutrition),
      ...List.filled(
        reconstructionCount.clamp(1, cycleLength),
        TreatmentType.reconstruction,
      ),
    ];

    // === Distribute evenly (avoid consecutive same type) ===
    while (pool.isNotEmpty && sequence.length < cycleLength) {
      TreatmentType? pick;
      for (final t in [
        TreatmentType.hydration,
        TreatmentType.nutrition,
        TreatmentType.reconstruction,
      ]) {
        if (pool.contains(t) &&
            (sequence.isEmpty || sequence.last != t)) {
          pick = t;
          break;
        }
      }
      pick ??= pool.first;
      sequence.add(pick);
      pool.remove(pick);
    }

    return sequence;
  }

  // === Pattern Options (multiple distributions per frequency) ===
  // weekday offsets: 0=Mon, 1=Tue, 2=Wed, 3=Thu, 4=Fri, 5=Sat, 6=Sun
  List<SchedulePattern> getPatternOptions(int frequency) {
    switch (frequency) {
      case 1:
        return const [
          SchedulePattern(id: 'mid', washDays: [2]),     // Wed
          SchedulePattern(id: 'weekend', washDays: [5]), // Sat
          SchedulePattern(id: 'sunday', washDays: [6]),  // Sun
        ];
      case 2:
        return const [
          SchedulePattern(id: 'tueFri', washDays: [1, 4]), // Tue, Fri
          SchedulePattern(id: 'monThu', washDays: [0, 3]), // Mon, Thu
          SchedulePattern(id: 'wedSat', washDays: [2, 5]), // Wed, Sat
        ];
      case 3:
        return const [
          SchedulePattern(id: 'mwf', washDays: [0, 2, 4]), // Mon, Wed, Fri
          SchedulePattern(id: 'tts', washDays: [1, 3, 5]), // Tue, Thu, Sat
          SchedulePattern(id: 'mts', washDays: [0, 3, 6]), // Mon, Thu, Sun
        ];
      case 4:
        return const [
          SchedulePattern(id: 'mwfsu', washDays: [0, 2, 4, 6]), // Mon, Wed, Fri, Sun
          SchedulePattern(id: 'mtfs', washDays: [0, 2, 4, 5]),  // Mon, Wed, Fri, Sat
          SchedulePattern(id: 'ttsu', washDays: [1, 3, 5, 6]),  // Tue, Thu, Sat, Sun
        ];
      default:
        return const [
          SchedulePattern(id: 'mwf', washDays: [0, 2, 4]),
        ];
    }
  }
}
