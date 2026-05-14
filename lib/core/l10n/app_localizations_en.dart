// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Hair Schedule';

  @override
  String get onboardingTitle1 => 'Your hair deserves a plan';

  @override
  String get onboardingDesc1 =>
      'A personalized routine based on your hair type and needs';

  @override
  String get onboardingTitle2 => 'Quick quiz, custom routine';

  @override
  String get onboardingDesc2 =>
      'Answer a few questions and get your ideal hair care schedule';

  @override
  String get onboardingTitle3 => 'Step-by-step tutorials';

  @override
  String get onboardingDesc3 => 'Learn the best techniques for each treatment';

  @override
  String get skip => 'Skip';

  @override
  String get getStarted => 'Get Started';

  @override
  String get next => 'Next';

  @override
  String get home => 'Home';

  @override
  String get calendar => 'Calendar';

  @override
  String get tutorials => 'Tutorials';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get todayRoutine => 'Today\'s Routine';

  @override
  String get noRoutineToday => 'Rest day! Your hair thanks you.';

  @override
  String get weeklyProgress => 'Weekly Progress';

  @override
  String completedOf(int completed, int total) {
    return '$completed of $total';
  }

  @override
  String get hydration => 'Hydration';

  @override
  String get nutrition => 'Nutrition';

  @override
  String get reconstruction => 'Reconstruction';

  @override
  String get restDay => 'Rest day';

  @override
  String get markComplete => 'Mark as Complete';

  @override
  String get completed => 'Completed!';

  @override
  String get done => 'Done';

  @override
  String get quizTitle => 'Let\'s get to know your hair';

  @override
  String get quizHairType => 'What\'s your hair type?';

  @override
  String get straight => 'Straight';

  @override
  String get wavy => 'Wavy';

  @override
  String get curly => 'Curly';

  @override
  String get coily => 'Coily';

  @override
  String get quizOiliness => 'How oily is your scalp?';

  @override
  String get oily => 'Oily';

  @override
  String get normal => 'Normal';

  @override
  String get dry => 'Dry';

  @override
  String get quizDamage => 'Is your hair damaged?';

  @override
  String get noDamage => 'No';

  @override
  String get lightDamage => 'A little';

  @override
  String get heavyDamage => 'Very damaged';

  @override
  String get quizChemical => 'Do you use chemical treatments?';

  @override
  String get noChemical => 'No';

  @override
  String get lightChemical => 'Light (dye)';

  @override
  String get heavyChemical => 'Heavy (bleach, straightening)';

  @override
  String get quizGoal => 'What\'s your main goal?';

  @override
  String get goalHydrate => 'Hydrate';

  @override
  String get goalNourish => 'Nourish';

  @override
  String get goalReconstruct => 'Repair damage';

  @override
  String get goalAntiFrizz => 'Reduce frizz';

  @override
  String get goalGrowth => 'Hair growth';

  @override
  String get quizWashFrequency => 'How many times do you wash per week?';

  @override
  String timesPerWeek(int count) {
    return '${count}x per week';
  }

  @override
  String get quizHeatUsage => 'Do you use heat tools?';

  @override
  String get heatNever => 'Never';

  @override
  String get heatSometimes => 'Sometimes';

  @override
  String get heatAlways => 'Often';

  @override
  String get generateRoutine => 'Generate My Routine';

  @override
  String get routineReady => 'Your routine is ready!';

  @override
  String get routineReadyDesc => 'Here\'s your personalized hair care schedule';

  @override
  String get startRoutine => 'Start My Routine';

  @override
  String get viewTutorial => 'View Tutorial';

  @override
  String get steps => 'Steps';

  @override
  String get stepByStep => 'Step-by-step';

  @override
  String get duration => 'Duration';

  @override
  String minutes(int min) {
    return '$min min';
  }

  @override
  String get tips => 'Tips';

  @override
  String get products => 'Products';

  @override
  String get tutorialHydration => 'Hydration Treatment';

  @override
  String get tutorialNutrition => 'Nutrition Treatment';

  @override
  String get tutorialReconstruction => 'Reconstruction Treatment';

  @override
  String get tutorialWashing => 'Hair Washing';

  @override
  String get tutorialScalp => 'Scalp Treatment';

  @override
  String get tutorialTrimming => 'Hair Trimming';

  @override
  String get retakeQuiz => 'Retake Quiz';

  @override
  String get hairProfile => 'Hair Profile';

  @override
  String get myHairProfile => 'My Hair Profile';

  @override
  String get language => 'Language';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get systemMode => 'System';

  @override
  String get notifications => 'Notifications';

  @override
  String get rateApp => 'Rate App';

  @override
  String get shareApp => 'Share App';

  @override
  String get feedback => 'Feedback';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get upcomingTreatments => 'Upcoming';

  @override
  String step(int number) {
    return 'Step $number';
  }

  @override
  String get procedure => 'Procedure';

  @override
  String get startProcedure => 'Start procedure';

  @override
  String get retakeProcedure => 'Redo procedure';

  @override
  String get finishProcedure => 'Finish procedure';

  @override
  String get procedureCompleted => 'Procedure completed';

  @override
  String get markAllSteps => 'Mark all steps';

  @override
  String get noRoutineYet => 'No routine yet';

  @override
  String get noRoutineYetDesc =>
      'Complete the quiz to generate your personalized routine.';

  @override
  String get noTutorialsAvailable => 'No tutorials available';

  @override
  String get shareAppMessage =>
      'Check out Hair Schedule — your personalized hair care routine!';

  @override
  String get chooseSchedule => 'Choose your schedule';

  @override
  String get chooseScheduleDesc =>
      'Pick the day distribution that fits your week best';

  @override
  String option(int number) {
    return 'Option $number';
  }

  @override
  String get selectThis => 'Select this';

  @override
  String get rescheduleProcedure => 'Reschedule';

  @override
  String get moveProcedure => 'Move procedure';

  @override
  String get moveProcedureDesc => 'Pick a new date for this procedure';

  @override
  String get missedProceduresTitle => 'You missed some procedures';

  @override
  String get missedProceduresDesc => 'Want to reschedule them?';

  @override
  String get reschedule => 'Reschedule';

  @override
  String missedSingleTitle(int count) {
    return '$count missed procedure';
  }

  @override
  String missedPluralTitle(int count) {
    return '$count missed procedures';
  }

  @override
  String get rescheduleAll => 'Reschedule to next available days';

  @override
  String get skipAll => 'Keep as is';

  @override
  String get monday => 'Mon';

  @override
  String get tuesday => 'Tue';

  @override
  String get wednesday => 'Wed';

  @override
  String get thursday => 'Thu';

  @override
  String get friday => 'Fri';

  @override
  String get saturday => 'Sat';

  @override
  String get sunday => 'Sun';

  @override
  String get unmarkDone => 'Unmark as done';

  @override
  String get unmarkTooltip => 'Unmark';
}
