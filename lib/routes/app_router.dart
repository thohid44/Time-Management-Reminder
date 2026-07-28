import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/utils/app_page_transitions.dart';
import 'package:note_alarm_app/features/alarm/presentation/screens/alarm_editor_screen.dart';
import 'package:note_alarm_app/features/alarm/presentation/screens/alarms_list_screen.dart';
import 'package:note_alarm_app/features/bootstrap/presentation/screens/bootstrap_screen.dart';
import 'package:note_alarm_app/features/calendar/presentation/screens/calendar_tab_screen.dart';
import 'package:note_alarm_app/features/home/presentation/screens/home_tab_screen.dart';
import 'package:note_alarm_app/features/notes/presentation/screens/note_detail_screen.dart';
import 'package:note_alarm_app/features/notes/presentation/screens/note_editor_screen.dart';
import 'package:note_alarm_app/features/notes/presentation/screens/notes_tab_screen.dart';
import 'package:note_alarm_app/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:note_alarm_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:note_alarm_app/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:note_alarm_app/features/reminder/presentation/screens/reminder_detail_screen.dart';
import 'package:note_alarm_app/features/reminder/presentation/screens/reminder_editor_screen.dart';
import 'package:note_alarm_app/features/reminder/presentation/screens/reminder_tab_screen.dart';
import 'package:note_alarm_app/features/settings/presentation/screens/legal_screens.dart';
import 'package:note_alarm_app/features/settings/presentation/screens/profile_screen.dart';
import 'package:note_alarm_app/features/settings/presentation/screens/settings_tab_screen.dart';
import 'package:note_alarm_app/features/expense/presentation/screens/expenses_dashboard_screen.dart';
import 'package:note_alarm_app/features/expense/presentation/screens/transaction_editor_screen.dart';
import 'package:note_alarm_app/features/journal/presentation/screens/journal_editor_screen.dart';
import 'package:note_alarm_app/features/medicine/presentation/screens/medicine_editor_screen.dart';
import 'package:note_alarm_app/features/medicine/presentation/screens/medicines_list_screen.dart';
import 'package:note_alarm_app/features/pomodoro/presentation/screens/pomodoro_screen.dart';
import 'package:note_alarm_app/features/search/presentation/screens/global_search_screen.dart';
import 'package:note_alarm_app/features/statistics/presentation/screens/statistics_screen.dart';
import 'package:note_alarm_app/features/journal/presentation/screens/journals_list_screen.dart';
import 'package:note_alarm_app/features/habit/presentation/screens/habit_detail_screen.dart';
import 'package:note_alarm_app/features/habit/presentation/screens/habits_list_screen.dart';
import 'package:note_alarm_app/features/todo/presentation/screens/task_editor_screen.dart';
import 'package:note_alarm_app/features/todo/presentation/screens/tasks_list_screen.dart';
import 'package:note_alarm_app/features/shell/presentation/screens/main_shell.dart';
import 'package:note_alarm_app/routes/route_names.dart';

class AppRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();
  static final shellNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter createRouter(OnboardingProvider onboardingProvider) {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: RouteNames.splash,
      refreshListenable: onboardingProvider,
      redirect: (context, state) {
        final location = state.matchedLocation;
        final isSplash = location == RouteNames.splash;
        final isOnboarding = location == RouteNames.onboarding;
        final isBootstrap = location == RouteNames.bootstrap;

        if (isBootstrap) return null;

        if (onboardingProvider.hasCompletedOnboarding &&
            (isSplash || isOnboarding)) {
          return RouteNames.home;
        }

        if (!onboardingProvider.hasCompletedOnboarding &&
            !isSplash &&
            !isOnboarding) {
          final isShellRoute = _shellPaths.contains(location) ||
              location.startsWith('/notes') ||
              location.startsWith('/reminder');
          if (isShellRoute) {
            return RouteNames.splash;
          }
        }

        return null;
      },
      routes: [
        AppPageTransitions.fadeRoute(
          path: RouteNames.bootstrap,
          builder: (context, state) => const BootstrapScreen(),
        ),
        AppPageTransitions.fadeRoute(
          path: RouteNames.splash,
          builder: (context, state) => const SplashScreen(),
        ),
        AppPageTransitions.fadeRoute(
          path: RouteNames.onboarding,
          builder: (context, state) => const OnboardingScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return MainShell(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: RouteNames.home,
                  builder: (context, state) => const HomeTabScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: RouteNames.notes,
                  builder: (context, state) => const NotesTabScreen(),
                  routes: [
                    AppPageTransitions.fadeRoute(
                      path: 'create',
                      parentNavigatorKey: rootNavigatorKey,
                      builder: (context, state) => const NoteEditorScreen(),
                    ),
                    AppPageTransitions.fadeRoute(
                      path: ':id',
                      parentNavigatorKey: rootNavigatorKey,
                      builder: (context, state) => NoteDetailScreen(
                        noteId: state.pathParameters['id']!,
                      ),
                      routes: [
                        AppPageTransitions.fadeRoute(
                          path: 'edit',
                          parentNavigatorKey: rootNavigatorKey,
                          builder: (context, state) => NoteEditorScreen(
                            noteId: state.pathParameters['id'],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: RouteNames.reminder,
                  builder: (context, state) => const ReminderTabScreen(),
                  routes: [
                    AppPageTransitions.fadeRoute(
                      path: 'create',
                      parentNavigatorKey: rootNavigatorKey,
                      builder: (context, state) =>
                          const ReminderEditorScreen(),
                    ),
                    AppPageTransitions.fadeRoute(
                      path: ':id',
                      parentNavigatorKey: rootNavigatorKey,
                      builder: (context, state) => ReminderDetailScreen(
                        reminderId: state.pathParameters['id']!,
                      ),
                      routes: [
                        AppPageTransitions.fadeRoute(
                          path: 'edit',
                          parentNavigatorKey: rootNavigatorKey,
                          builder: (context, state) => ReminderEditorScreen(
                            reminderId: state.pathParameters['id'],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: RouteNames.calendar,
                  builder: (context, state) => const CalendarTabScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: RouteNames.settings,
                  builder: (context, state) => const SettingsTabScreen(),
                ),
              ],
            ),
          ],
        ),
        ..._secondaryRoutes,
      ],
    );
  }

  static const _shellPaths = {
    RouteNames.home,
    RouteNames.notes,
    RouteNames.reminder,
    RouteNames.calendar,
    RouteNames.settings,
  };

  static final List<GoRoute> _secondaryRoutes = [
    AppPageTransitions.fadeRoute(
      path: RouteNames.alarm,
      builder: (context, state) => const AlarmsListScreen(),
      routes: [
        AppPageTransitions.fadeRoute(
          path: 'create',
          builder: (context, state) => AlarmEditorScreen(
            linkedNoteId: state.uri.queryParameters['noteId'],
          ),
        ),
        AppPageTransitions.fadeRoute(
          path: ':id/edit',
          builder: (context, state) => AlarmEditorScreen(
            alarmId: state.pathParameters['id'],
          ),
        ),
      ],
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.todo,
      builder: (context, state) => const TasksListScreen(),
      routes: [
        AppPageTransitions.fadeRoute(
          path: 'create',
          builder: (context, state) => const TaskEditorScreen(),
        ),
        AppPageTransitions.fadeRoute(
          path: ':id/edit',
          builder: (context, state) => TaskEditorScreen(
            taskId: state.pathParameters['id'],
          ),
        ),
      ],
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.habit,
      builder: (context, state) => const HabitsListScreen(),
      routes: [
        AppPageTransitions.fadeRoute(
          path: ':id',
          builder: (context, state) => HabitDetailScreen(
            habitId: state.pathParameters['id']!,
          ),
        ),
      ],
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.journal,
      builder: (context, state) => const JournalsListScreen(),
      routes: [
        AppPageTransitions.fadeRoute(
          path: 'create',
          builder: (context, state) => const JournalEditorScreen(),
        ),
        AppPageTransitions.fadeRoute(
          path: ':id',
          builder: (context, state) => JournalEditorScreen(
            entryId: state.pathParameters['id'],
            readOnly: true,
          ),
        ),
      ],
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.expense,
      builder: (context, state) => const ExpensesDashboardScreen(),
      routes: [
        AppPageTransitions.fadeRoute(
          path: 'create',
          builder: (context, state) => const TransactionEditorScreen(),
        ),
        AppPageTransitions.fadeRoute(
          path: ':id/edit',
          builder: (context, state) => TransactionEditorScreen(
            transactionId: state.pathParameters['id'],
          ),
        ),
      ],
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.medicine,
      builder: (context, state) => const MedicinesListScreen(),
      routes: [
        AppPageTransitions.fadeRoute(
          path: 'create',
          builder: (context, state) => const MedicineEditorScreen(),
        ),
        AppPageTransitions.fadeRoute(
          path: ':id/edit',
          builder: (context, state) => MedicineEditorScreen(
            medicineId: state.pathParameters['id'],
          ),
        ),
      ],
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.pomodoro,
      builder: (context, state) => const PomodoroScreen(),
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.search,
      builder: (context, state) => const GlobalSearchScreen(),
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.statistics,
      builder: (context, state) => const StatisticsScreen(),
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.about,
      builder: (context, state) => const AboutScreen(),
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.privacy,
      builder: (context, state) => const PrivacyPolicyScreen(),
    ),
    AppPageTransitions.fadeRoute(
      path: RouteNames.terms,
      builder: (context, state) => const TermsOfServiceScreen(),
    ),
  ];
}
