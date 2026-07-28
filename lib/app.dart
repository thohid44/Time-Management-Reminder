import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/services/notification_service.dart';
import 'package:note_alarm_app/core/theme/app_theme.dart';
import 'package:note_alarm_app/features/alarm/data/alarm_repository.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/calendar/data/calendar_event_repository.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';
import 'package:note_alarm_app/features/calendar/providers/calendar_provider.dart';
import 'package:note_alarm_app/features/expense/data/transaction_repository.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/features/habit/data/habit_repository.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:note_alarm_app/features/journal/data/journal_repository.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';
import 'package:note_alarm_app/features/journal/providers/journals_provider.dart';
import 'package:note_alarm_app/features/medicine/data/medicine_repository.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/medicine/providers/medicines_provider.dart';
import 'package:note_alarm_app/features/notes/data/note_repository.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/onboarding/data/onboarding_repository.dart';
import 'package:note_alarm_app/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:note_alarm_app/features/pomodoro/data/pomodoro_repository.dart';
import 'package:note_alarm_app/features/pomodoro/providers/pomodoro_provider.dart';
import 'package:note_alarm_app/features/reminder/data/reminder_repository.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:note_alarm_app/features/settings/models/app_settings_model.dart';
import 'package:note_alarm_app/features/settings/providers/settings_provider.dart';
import 'package:note_alarm_app/features/settings/providers/theme_provider.dart';
import 'package:note_alarm_app/features/todo/data/task_repository.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:note_alarm_app/routes/app_router.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class App extends StatefulWidget {
  const App({
    super.key,
    this.initialSettings = AppSettings.defaults,
    this.hasCompletedOnboarding = false,
    this.initialReminders,
    this.initialNotes,
    this.initialAlarms,
    this.initialTasks,
    this.initialCalendarEvents,
    this.initialHabits,
    this.initialJournalEntries,
    this.initialTransactions,
    this.initialMedicines,
    this.initialPomodoroSessions,
    this.initialPomodoroSettings,
    this.settingsRepository,
    this.onboardingRepository,
    this.reminderRepository,
    this.noteRepository,
    this.alarmRepository,
    this.taskRepository,
    this.calendarEventRepository,
    this.habitRepository,
    this.journalRepository,
    this.transactionRepository,
    this.medicineRepository,
    this.pomodoroRepository,
    this.notificationService,
  });

  final AppSettings initialSettings;
  final bool hasCompletedOnboarding;
  final List<Reminder>? initialReminders;
  final List<Note>? initialNotes;
  final List<Alarm>? initialAlarms;
  final List<Task>? initialTasks;
  final List<CalendarEvent>? initialCalendarEvents;
  final List<Habit>? initialHabits;
  final List<JournalEntry>? initialJournalEntries;
  final List<Transaction>? initialTransactions;
  final List<Medicine>? initialMedicines;
  final List<PomodoroSession>? initialPomodoroSessions;
  final PomodoroSettings? initialPomodoroSettings;
  final SettingsRepository? settingsRepository;
  final OnboardingRepository? onboardingRepository;
  final ReminderRepository? reminderRepository;
  final NoteRepository? noteRepository;
  final AlarmRepository? alarmRepository;
  final TaskRepository? taskRepository;
  final CalendarEventRepository? calendarEventRepository;
  final HabitRepository? habitRepository;
  final JournalRepository? journalRepository;
  final TransactionRepository? transactionRepository;
  final MedicineRepository? medicineRepository;
  final PomodoroRepository? pomodoroRepository;
  final NotificationService? notificationService;
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final OnboardingProvider _onboardingProvider;
  late final NotesProvider _notesProvider;
  late final RemindersProvider _remindersProvider;
  late final AlarmsProvider _alarmsProvider;
  late final CalendarProvider _calendarProvider;
  late final TasksProvider _tasksProvider;
  late final HabitsProvider _habitsProvider;
  late final JournalsProvider _journalsProvider;
  late final ExpensesProvider _expensesProvider;
  late final MedicinesProvider _medicinesProvider;
  late final PomodoroProvider _pomodoroProvider;
  late final ThemeProvider _themeProvider;
  late final SettingsProvider _settingsProvider;
  late final AppRouterHolder _routerHolder;
  late bool _medicineNotificationsEnabled;
  late bool _remindersNotificationsEnabled;
  late bool _alarmsNotificationsEnabled;

  @override
  void initState() {
    super.initState();
    _medicineNotificationsEnabled = widget.initialSettings.medicineEnabled;
    _remindersNotificationsEnabled = widget.initialSettings.remindersEnabled;
    _alarmsNotificationsEnabled = widget.initialSettings.alarmsEnabled;
    _onboardingProvider = OnboardingProvider(
      hasCompletedOnboarding: widget.hasCompletedOnboarding,
      repository: widget.onboardingRepository,
    );
    _notesProvider = NotesProvider(
      initialNotes: widget.initialNotes,
      repository: widget.noteRepository,
    );
    _remindersProvider = RemindersProvider(
      initialReminders: widget.initialReminders,
      repository: widget.reminderRepository,
      notificationService: widget.notificationService,
      settingsRepository: widget.settingsRepository,
    );
    _alarmsProvider = AlarmsProvider(
      initialAlarms: widget.initialAlarms,
      repository: widget.alarmRepository,
      notificationService: widget.notificationService,
      settingsRepository: widget.settingsRepository,
    );
    _calendarProvider = CalendarProvider(
      initialEvents: widget.initialCalendarEvents,
      repository: widget.calendarEventRepository,
    );
    _tasksProvider = TasksProvider(
      initialTasks: widget.initialTasks,
      repository: widget.taskRepository,
    );
    _habitsProvider = HabitsProvider(
      initialHabits: widget.initialHabits,
      repository: widget.habitRepository,
    );
    _journalsProvider = JournalsProvider(
      initialEntries: widget.initialJournalEntries,
      repository: widget.journalRepository,
    );
    _expensesProvider = ExpensesProvider(
      initialTransactions: widget.initialTransactions,
      repository: widget.transactionRepository,
    );
    _medicinesProvider = MedicinesProvider(
      initialMedicines: widget.initialMedicines,
      repository: widget.medicineRepository,
      notificationService: widget.notificationService,
      settingsRepository: widget.settingsRepository,
    );
    _pomodoroProvider = PomodoroProvider(
      initialSessions: widget.initialPomodoroSessions,
      initialSettings: widget.initialPomodoroSettings,
      repository: widget.pomodoroRepository,
    );    _themeProvider = ThemeProvider(
      initialThemeMode: widget.initialSettings.themeMode,
      repository: widget.settingsRepository,
    );
    _settingsProvider = SettingsProvider(
      initialSettings: widget.initialSettings,
      repository: widget.settingsRepository,
    );
    _routerHolder = AppRouterHolder(_onboardingProvider);

    widget.notificationService?.onNotificationTap = _onNotificationTap;
    _settingsProvider.addListener(_onSettingsChanged);
  }

  void _onSettingsChanged() {
    final medicineEnabled = _settingsProvider.medicineEnabled;
    if (medicineEnabled != _medicineNotificationsEnabled) {
      _medicineNotificationsEnabled = medicineEnabled;
      unawaited(_medicinesProvider.resyncNotifications());
    }

    final remindersEnabled = _settingsProvider.remindersEnabled;
    if (remindersEnabled != _remindersNotificationsEnabled) {
      _remindersNotificationsEnabled = remindersEnabled;
      unawaited(_remindersProvider.resyncNotifications());
    }

    final alarmsEnabled = _settingsProvider.alarmsEnabled;
    if (alarmsEnabled != _alarmsNotificationsEnabled) {
      _alarmsNotificationsEnabled = alarmsEnabled;
      unawaited(_alarmsProvider.resyncNotifications());
    }
  }

  void _onNotificationTap(String? payload) {
    final reminderId = NotificationService.reminderIdFromPayload(payload);
    if (reminderId != null) {
      _routerHolder.router.push('${RouteNames.reminder}/$reminderId');
      return;
    }

    final alarmId = NotificationService.alarmIdFromPayload(payload);
    if (alarmId != null) {
      _routerHolder.router.push(RouteNames.alarm);
      return;
    }

    final medicineId = NotificationService.medicineIdFromPayload(payload);
    if (medicineId != null) {
      _routerHolder.router.push(RouteNames.medicine);
    }
  }

  @override
  void dispose() {
    _settingsProvider.removeListener(_onSettingsChanged);
    if (widget.notificationService?.onNotificationTap == _onNotificationTap) {
      widget.notificationService?.onNotificationTap = null;
    }
    _onboardingProvider.dispose();
    _notesProvider.dispose();
    _remindersProvider.dispose();
    _alarmsProvider.dispose();
    _calendarProvider.dispose();
    _tasksProvider.dispose();
    _habitsProvider.dispose();
    _journalsProvider.dispose();
    _expensesProvider.dispose();
    _medicinesProvider.dispose();
    _pomodoroProvider.dispose();
    _themeProvider.dispose();
    _settingsProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _onboardingProvider),
        ChangeNotifierProvider.value(value: _notesProvider),
        ChangeNotifierProvider.value(value: _remindersProvider),
        ChangeNotifierProvider.value(value: _alarmsProvider),
        ChangeNotifierProvider.value(value: _calendarProvider),
        ChangeNotifierProvider.value(value: _tasksProvider),
        ChangeNotifierProvider.value(value: _habitsProvider),
        ChangeNotifierProvider.value(value: _journalsProvider),
        ChangeNotifierProvider.value(value: _expensesProvider),
        ChangeNotifierProvider.value(value: _medicinesProvider),
        ChangeNotifierProvider.value(value: _pomodoroProvider),
        ChangeNotifierProvider.value(value: _themeProvider),
        ChangeNotifierProvider.value(value: _settingsProvider),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp.router(
            title: 'Productivity Pro',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: theme.themeMode,
            routerConfig: _routerHolder.router,
          );
        },
      ),
    );
  }
}

class AppRouterHolder {
  AppRouterHolder(OnboardingProvider provider)
      : router = AppRouter.createRouter(provider);

  final GoRouter router;
}
