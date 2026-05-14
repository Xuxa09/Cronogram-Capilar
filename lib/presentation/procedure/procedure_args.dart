import '../../data/models/tutorial_model.dart';

// === Procedure Args ===
class ProcedureArgs {
  final TutorialModel tutorial;
  final DateTime date;

  const ProcedureArgs({
    required this.tutorial,
    required this.date,
  });
}
