import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Hair Schedule'**
  String get appTitle;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Your hair deserves a plan'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'A personalized routine based on your hair type and needs'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Quick quiz, custom routine'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Answer a few questions and get your ideal hair care schedule'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step tutorials'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Learn the best techniques for each treatment'**
  String get onboardingDesc3;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @tutorials.
  ///
  /// In en, this message translates to:
  /// **'Tutorials'**
  String get tutorials;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @todayRoutine.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Routine'**
  String get todayRoutine;

  /// No description provided for @noRoutineToday.
  ///
  /// In en, this message translates to:
  /// **'Rest day! Your hair thanks you.'**
  String get noRoutineToday;

  /// No description provided for @weeklyProgress.
  ///
  /// In en, this message translates to:
  /// **'Weekly Progress'**
  String get weeklyProgress;

  /// No description provided for @completedOf.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total}'**
  String completedOf(int completed, int total);

  /// No description provided for @hydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get hydration;

  /// No description provided for @nutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutrition;

  /// No description provided for @reconstruction.
  ///
  /// In en, this message translates to:
  /// **'Reconstruction'**
  String get reconstruction;

  /// No description provided for @restDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDay;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as Complete'**
  String get markComplete;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed!'**
  String get completed;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @quizTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s get to know your hair'**
  String get quizTitle;

  /// No description provided for @quizHairType.
  ///
  /// In en, this message translates to:
  /// **'What\'s your hair type?'**
  String get quizHairType;

  /// No description provided for @straight.
  ///
  /// In en, this message translates to:
  /// **'Straight'**
  String get straight;

  /// No description provided for @wavy.
  ///
  /// In en, this message translates to:
  /// **'Wavy'**
  String get wavy;

  /// No description provided for @curly.
  ///
  /// In en, this message translates to:
  /// **'Curly'**
  String get curly;

  /// No description provided for @coily.
  ///
  /// In en, this message translates to:
  /// **'Coily'**
  String get coily;

  /// No description provided for @quizOiliness.
  ///
  /// In en, this message translates to:
  /// **'How oily is your scalp?'**
  String get quizOiliness;

  /// No description provided for @oily.
  ///
  /// In en, this message translates to:
  /// **'Oily'**
  String get oily;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @dry.
  ///
  /// In en, this message translates to:
  /// **'Dry'**
  String get dry;

  /// No description provided for @quizDamage.
  ///
  /// In en, this message translates to:
  /// **'Is your hair damaged?'**
  String get quizDamage;

  /// No description provided for @noDamage.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noDamage;

  /// No description provided for @lightDamage.
  ///
  /// In en, this message translates to:
  /// **'A little'**
  String get lightDamage;

  /// No description provided for @heavyDamage.
  ///
  /// In en, this message translates to:
  /// **'Very damaged'**
  String get heavyDamage;

  /// No description provided for @quizChemical.
  ///
  /// In en, this message translates to:
  /// **'Do you use chemical treatments?'**
  String get quizChemical;

  /// No description provided for @noChemical.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noChemical;

  /// No description provided for @lightChemical.
  ///
  /// In en, this message translates to:
  /// **'Light (dye)'**
  String get lightChemical;

  /// No description provided for @heavyChemical.
  ///
  /// In en, this message translates to:
  /// **'Heavy (bleach, straightening)'**
  String get heavyChemical;

  /// No description provided for @quizGoal.
  ///
  /// In en, this message translates to:
  /// **'What\'s your main goal?'**
  String get quizGoal;

  /// No description provided for @goalHydrate.
  ///
  /// In en, this message translates to:
  /// **'Hydrate'**
  String get goalHydrate;

  /// No description provided for @goalNourish.
  ///
  /// In en, this message translates to:
  /// **'Nourish'**
  String get goalNourish;

  /// No description provided for @goalReconstruct.
  ///
  /// In en, this message translates to:
  /// **'Repair damage'**
  String get goalReconstruct;

  /// No description provided for @goalAntiFrizz.
  ///
  /// In en, this message translates to:
  /// **'Reduce frizz'**
  String get goalAntiFrizz;

  /// No description provided for @goalGrowth.
  ///
  /// In en, this message translates to:
  /// **'Hair growth'**
  String get goalGrowth;

  /// No description provided for @quizWashFrequency.
  ///
  /// In en, this message translates to:
  /// **'How many times do you wash per week?'**
  String get quizWashFrequency;

  /// No description provided for @timesPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{count}x per week'**
  String timesPerWeek(int count);

  /// No description provided for @quizHeatUsage.
  ///
  /// In en, this message translates to:
  /// **'Do you use heat tools?'**
  String get quizHeatUsage;

  /// No description provided for @heatNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get heatNever;

  /// No description provided for @heatSometimes.
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get heatSometimes;

  /// No description provided for @heatAlways.
  ///
  /// In en, this message translates to:
  /// **'Often'**
  String get heatAlways;

  /// No description provided for @generateRoutine.
  ///
  /// In en, this message translates to:
  /// **'Generate My Routine'**
  String get generateRoutine;

  /// No description provided for @routineReady.
  ///
  /// In en, this message translates to:
  /// **'Your routine is ready!'**
  String get routineReady;

  /// No description provided for @routineReadyDesc.
  ///
  /// In en, this message translates to:
  /// **'Here\'s your personalized hair care schedule'**
  String get routineReadyDesc;

  /// No description provided for @startRoutine.
  ///
  /// In en, this message translates to:
  /// **'Start My Routine'**
  String get startRoutine;

  /// No description provided for @viewTutorial.
  ///
  /// In en, this message translates to:
  /// **'View Tutorial'**
  String get viewTutorial;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @stepByStep.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step'**
  String get stepByStep;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'{min} min'**
  String minutes(int min);

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @tutorialHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration Treatment'**
  String get tutorialHydration;

  /// No description provided for @tutorialNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Treatment'**
  String get tutorialNutrition;

  /// No description provided for @tutorialReconstruction.
  ///
  /// In en, this message translates to:
  /// **'Reconstruction Treatment'**
  String get tutorialReconstruction;

  /// No description provided for @tutorialWashing.
  ///
  /// In en, this message translates to:
  /// **'Hair Washing'**
  String get tutorialWashing;

  /// No description provided for @tutorialScalp.
  ///
  /// In en, this message translates to:
  /// **'Scalp Treatment'**
  String get tutorialScalp;

  /// No description provided for @tutorialTrimming.
  ///
  /// In en, this message translates to:
  /// **'Hair Trimming'**
  String get tutorialTrimming;

  /// No description provided for @retakeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retake Quiz'**
  String get retakeQuiz;

  /// No description provided for @hairProfile.
  ///
  /// In en, this message translates to:
  /// **'Hair Profile'**
  String get hairProfile;

  /// No description provided for @myHairProfile.
  ///
  /// In en, this message translates to:
  /// **'My Hair Profile'**
  String get myHairProfile;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateApp;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareApp;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @upcomingTreatments.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcomingTreatments;

  /// No description provided for @step.
  ///
  /// In en, this message translates to:
  /// **'Step {number}'**
  String step(int number);

  /// No description provided for @procedure.
  ///
  /// In en, this message translates to:
  /// **'Procedure'**
  String get procedure;

  /// No description provided for @startProcedure.
  ///
  /// In en, this message translates to:
  /// **'Start procedure'**
  String get startProcedure;

  /// No description provided for @retakeProcedure.
  ///
  /// In en, this message translates to:
  /// **'Redo procedure'**
  String get retakeProcedure;

  /// No description provided for @finishProcedure.
  ///
  /// In en, this message translates to:
  /// **'Finish procedure'**
  String get finishProcedure;

  /// No description provided for @procedureCompleted.
  ///
  /// In en, this message translates to:
  /// **'Procedure completed'**
  String get procedureCompleted;

  /// No description provided for @markAllSteps.
  ///
  /// In en, this message translates to:
  /// **'Mark all steps'**
  String get markAllSteps;

  /// No description provided for @noRoutineYet.
  ///
  /// In en, this message translates to:
  /// **'No routine yet'**
  String get noRoutineYet;

  /// No description provided for @noRoutineYetDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete the quiz to generate your personalized routine.'**
  String get noRoutineYetDesc;

  /// No description provided for @noTutorialsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tutorials available'**
  String get noTutorialsAvailable;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Check out Hair Schedule — your personalized hair care routine!'**
  String get shareAppMessage;

  /// No description provided for @chooseSchedule.
  ///
  /// In en, this message translates to:
  /// **'Choose your schedule'**
  String get chooseSchedule;

  /// No description provided for @chooseScheduleDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick the day distribution that fits your week best'**
  String get chooseScheduleDesc;

  /// No description provided for @option.
  ///
  /// In en, this message translates to:
  /// **'Option {number}'**
  String option(int number);

  /// No description provided for @selectThis.
  ///
  /// In en, this message translates to:
  /// **'Select this'**
  String get selectThis;

  /// No description provided for @rescheduleProcedure.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get rescheduleProcedure;

  /// No description provided for @moveProcedure.
  ///
  /// In en, this message translates to:
  /// **'Move procedure'**
  String get moveProcedure;

  /// No description provided for @moveProcedureDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick a new date for this procedure'**
  String get moveProcedureDesc;

  /// No description provided for @missedProceduresTitle.
  ///
  /// In en, this message translates to:
  /// **'You missed some procedures'**
  String get missedProceduresTitle;

  /// No description provided for @missedProceduresDesc.
  ///
  /// In en, this message translates to:
  /// **'Want to reschedule them?'**
  String get missedProceduresDesc;

  /// No description provided for @reschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get reschedule;

  /// No description provided for @missedSingleTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} missed procedure'**
  String missedSingleTitle(int count);

  /// No description provided for @missedPluralTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} missed procedures'**
  String missedPluralTitle(int count);

  /// No description provided for @rescheduleAll.
  ///
  /// In en, this message translates to:
  /// **'Reschedule to next available days'**
  String get rescheduleAll;

  /// No description provided for @skipAll.
  ///
  /// In en, this message translates to:
  /// **'Keep as is'**
  String get skipAll;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sunday;

  /// No description provided for @unmarkDone.
  ///
  /// In en, this message translates to:
  /// **'Unmark as done'**
  String get unmarkDone;

  /// No description provided for @unmarkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Unmark'**
  String get unmarkTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
