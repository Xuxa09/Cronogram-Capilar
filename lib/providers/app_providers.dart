import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/services/hair_test_data_service.dart';
import '../data/services/routine_generator_service.dart';
import '../data/services/storage_service.dart';
import '../data/services/tutorial_data_service.dart';
import '../presentation/calendar/calendar_view_model.dart';
import '../presentation/home/home_view_model.dart';
import '../presentation/settings/settings_view_model.dart';
import '../presentation/tutorials/tutorials_view_model.dart';

// === App Providers ===
List<SingleChildWidget> createAppProviders(SharedPreferences prefs) {
  final storageService = StorageService(prefs);
  final tutorialDataService = TutorialDataService();
  final routineGeneratorService = RoutineGeneratorService();
  final hairTestDataService = HairTestDataService();

  return [
    // === Services ===
    Provider<StorageService>.value(value: storageService),
    Provider<TutorialDataService>.value(value: tutorialDataService),
    Provider<RoutineGeneratorService>.value(value: routineGeneratorService),
    Provider<HairTestDataService>.value(value: hairTestDataService),

    // === View Models ===
    ChangeNotifierProvider(
      create: (_) => SettingsViewModel(storageService),
    ),
    ChangeNotifierProvider(
      create: (_) => HomeViewModel(storageService),
    ),
    ChangeNotifierProvider(
      create: (_) => CalendarViewModel(storageService),
    ),
    ChangeNotifierProvider(
      create: (_) => TutorialsViewModel(tutorialDataService),
    ),
  ];
}
