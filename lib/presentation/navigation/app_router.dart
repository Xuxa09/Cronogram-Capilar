import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/hair_profile_model.dart';
import '../../data/models/routine_day_model.dart';
import '../../data/models/tutorial_model.dart';
import '../../data/services/routine_generator_service.dart';
import '../../data/services/storage_service.dart';
import '../calendar/calendar_screen.dart';
import '../home/home_screen.dart';
import '../onboarding/onboarding_screen.dart';
import '../profile/profile_screen.dart';
import '../quiz/quiz_screen.dart';
import '../routine_result/routine_result_screen.dart';
import '../schedule_options/schedule_options_screen.dart';
import '../settings/settings_screen.dart';
import '../tutorial_detail/tutorial_detail_screen.dart';
import '../tutorials/tutorials_screen.dart';
import 'main_shell.dart';

// === Route Paths ===
class RoutePaths {
  static const onboarding = '/onboarding';
  static const quiz = '/quiz';
  static const scheduleOptions = '/schedule-options';
  static const routineResult = '/routine-result';
  static const home = '/home';
  static const calendar = '/calendar';
  static const tutorials = '/tutorials';
  static const tutorialDetail = '/tutorial-detail';
  static const profile = '/profile';
  static const settings = '/settings';
}

// === App Router ===
class AppRouter {
  final StorageService storage;
  final RoutineGeneratorService routineGenerator;

  // === Per-branch navigator keys — used to pop pushed sub-screens
  // when the user taps another bottom-nav tab.
  final _branchKeys = List.generate(4, (_) => GlobalKey<NavigatorState>());

  AppRouter({
    required this.storage,
    required this.routineGenerator,
  });

  late final router = GoRouter(
    initialLocation: _initialLocation,
    routes: [
      // === Onboarding ===
      GoRoute(
        path: RoutePaths.onboarding,
        builder: (context, state) => OnboardingScreen(
          onComplete: () {
            storage.setOnboardingCompleted();
            GoRouter.of(context).go(RoutePaths.quiz);
          },
        ),
      ),

      // === Quiz ===
      GoRoute(
        path: RoutePaths.quiz,
        builder: (context, state) => QuizScreen(
          onComplete: (HairProfileModel profile) async {
            await storage.saveHairProfile(profile);
            if (context.mounted) {
              GoRouter.of(context).go(
                RoutePaths.scheduleOptions,
                extra: profile,
              );
            }
          },
        ),
      ),

      // === Schedule Options ===
      GoRoute(
        path: RoutePaths.scheduleOptions,
        builder: (context, state) {
          final profile = state.extra as HairProfileModel? ??
              storage.getHairProfile();
          if (profile == null) {
            // Fallback: redirect to quiz if no profile
            WidgetsBinding.instance.addPostFrameCallback((_) {
              GoRouter.of(context).go(RoutePaths.quiz);
            });
            return const SizedBox.shrink();
          }
          return ScheduleOptionsScreen(
            profile: profile,
            generator: routineGenerator,
            onSelected: (washDays) async {
              final routineData =
                  routineGenerator.generate(profile, washDays: washDays);
              await storage.saveRoutineData(routineData);
              await storage.setQuizCompleted();
              if (context.mounted) {
                GoRouter.of(context).go(
                  RoutePaths.routineResult,
                  extra: routineData,
                );
              }
            },
          );
        },
      ),

      // === Routine Result ===
      GoRoute(
        path: RoutePaths.routineResult,
        builder: (context, state) {
          final routineData = state.extra as RoutineData? ??
              storage.getRoutineData() ??
              const RoutineData(days: []);
          return RoutineResultScreen(
            routineData: routineData,
            onStart: () => GoRouter.of(context).go(RoutePaths.home),
          );
        },
      ),

      // === Main Shell (Bottom Nav) ===
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => MainShell(
          currentIndex: navigationShell.currentIndex,
          onTabChanged: (index) {
            // === Pop pushed sub-screens from the current branch so they
            // behave like modals (don't survive a tab change). ===
            final currentNav =
                _branchKeys[navigationShell.currentIndex].currentState;
            while (currentNav?.canPop() ?? false) {
              currentNav!.pop();
            }
            navigationShell.goBranch(index);
          },
          child: navigationShell,
        ),
        branches: [
          // === Home Tab ===
          StatefulShellBranch(navigatorKey: _branchKeys[0], routes: [
            GoRoute(
              path: RoutePaths.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ]),

          // === Calendar Tab ===
          StatefulShellBranch(navigatorKey: _branchKeys[1], routes: [
            GoRoute(
              path: RoutePaths.calendar,
              builder: (context, state) => const CalendarScreen(),
            ),
          ]),

          // === Tutorials Tab ===
          StatefulShellBranch(navigatorKey: _branchKeys[2], routes: [
            GoRoute(
              path: RoutePaths.tutorials,
              builder: (context, state) => const TutorialsScreen(),
            ),
          ]),

          // === Profile Tab ===
          StatefulShellBranch(navigatorKey: _branchKeys[3], routes: [
            GoRoute(
              path: RoutePaths.profile,
              builder: (context, state) => ProfileScreen(
                onRetakeQuiz: () async {
                  await storage.clearQuizData();
                  if (context.mounted) {
                    GoRouter.of(context).go(RoutePaths.quiz);
                  }
                },
                onOpenSettings: () =>
                    GoRouter.of(context).push(RoutePaths.settings),
              ),
            ),
          ]),
        ],
      ),

      // === Tutorial Detail ===
      GoRoute(
        path: RoutePaths.tutorialDetail,
        builder: (context, state) {
          final tutorial = state.extra as TutorialModel;
          return TutorialDetailScreen(tutorial: tutorial);
        },
      ),

      // === Settings ===
      GoRoute(
        path: RoutePaths.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );

  // === Initial Location ===
  String get _initialLocation {
    if (!storage.hasCompletedOnboarding) return RoutePaths.onboarding;
    if (!storage.hasCompletedQuiz) return RoutePaths.quiz;
    return RoutePaths.home;
  }
}
