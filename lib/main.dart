import 'package:flutter/material.dart';
import 'package:note_alarm_app/app.dart';
import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/di/service_locator.dart';
import 'package:note_alarm_app/core/services/attachment_service.dart';
import 'package:note_alarm_app/core/services/notification_service.dart';
import 'package:note_alarm_app/core/services/permission_service.dart';
import 'package:note_alarm_app/features/alarm/data/alarm_repository.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';
import 'package:note_alarm_app/features/calendar/data/calendar_event_repository.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';
import 'package:note_alarm_app/features/expense/data/transaction_repository.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';
import 'package:note_alarm_app/features/habit/data/habit_repository.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';
import 'package:note_alarm_app/features/journal/data/journal_repository.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';
import 'package:note_alarm_app/features/medicine/data/medicine_repository.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/notes/data/note_repository.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:note_alarm_app/features/onboarding/data/onboarding_repository.dart';
import 'package:note_alarm_app/features/pomodoro/data/pomodoro_repository.dart';
import 'package:note_alarm_app/features/reminder/data/reminder_repository.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:note_alarm_app/features/settings/models/app_settings_model.dart';
import 'package:note_alarm_app/features/todo/data/task_repository.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServiceLocator();

  final dbResult = await sl<DatabaseService>().init();
  dbResult.when(
    success: (_) {},
    failure: (failure) {
      debugPrint('Database init failed: ${failure.message}');
    },
  );

  await sl<AttachmentService>().ensureDirectories();

  final notificationResult = await sl<NotificationService>().init();
  notificationResult.when(
    success: (_) {},
    failure: (failure) {
      debugPrint('Notification init failed: ${failure.message}');
    },
  );

  final notificationPermission =
      await sl<PermissionService>().request(AppPermission.notification);
  notificationPermission.when(
    success: (_) {},
    failure: (failure) {
      debugPrint('Notification permission: ${failure.message}');
    },
  );

  final settingsResult = await sl<SettingsRepository>().load();
  final initialSettings = settingsResult.valueOrNull ?? AppSettings.defaults;
  final hasCompletedOnboarding = sl<OnboardingRepository>().isCompleted();

  final remindersResult = await sl<ReminderRepository>().getAll();
  final initialReminders = remindersResult.valueOrNull ?? const <Reminder>[];

  final notesResult = await sl<NoteRepository>().getAll();
  final initialNotes = notesResult.valueOrNull ?? const <Note>[];

  final alarmsResult = await sl<AlarmRepository>().getAll();
  final initialAlarms = alarmsResult.valueOrNull ?? const <Alarm>[];

  final tasksResult = await sl<TaskRepository>().getAll();
  final initialTasks = tasksResult.valueOrNull ?? const <Task>[];

  final eventsResult = await sl<CalendarEventRepository>().getAll();
  final initialCalendarEvents =
      eventsResult.valueOrNull ?? const <CalendarEvent>[];

  final habitsResult = await sl<HabitRepository>().getAll();
  final initialHabits = habitsResult.valueOrNull ?? const <Habit>[];

  final journalsResult = await sl<JournalRepository>().getAll();
  final initialJournalEntries =
      journalsResult.valueOrNull ?? const <JournalEntry>[];

  final transactionsResult = await sl<TransactionRepository>().getAll();
  final initialTransactions =
      transactionsResult.valueOrNull ?? const <Transaction>[];

  final medicinesResult = await sl<MedicineRepository>().getAll();
  final initialMedicines = medicinesResult.valueOrNull ?? const <Medicine>[];

  final pomodoroSessionsResult =
      await sl<PomodoroRepository>().getAllSessions();
  final initialPomodoroSessions =
      pomodoroSessionsResult.valueOrNull ?? const <PomodoroSession>[];

  final pomodoroSettingsResult = await sl<PomodoroRepository>().loadSettings();
  final initialPomodoroSettings =
      pomodoroSettingsResult.valueOrNull ?? PomodoroSettings.defaults;

  runApp(
    App(
      initialSettings: initialSettings,
      hasCompletedOnboarding: hasCompletedOnboarding,
      initialReminders: initialReminders,
      initialNotes: initialNotes,
      initialAlarms: initialAlarms,
      initialTasks: initialTasks,
      initialCalendarEvents: initialCalendarEvents,
      initialHabits: initialHabits,
      initialJournalEntries: initialJournalEntries,
      initialTransactions: initialTransactions,
      initialMedicines: initialMedicines,
      initialPomodoroSessions: initialPomodoroSessions,
      initialPomodoroSettings: initialPomodoroSettings,
      settingsRepository: sl<SettingsRepository>(),
      onboardingRepository: sl<OnboardingRepository>(),
      reminderRepository: sl<ReminderRepository>(),
      noteRepository: sl<NoteRepository>(),
      alarmRepository: sl<AlarmRepository>(),
      taskRepository: sl<TaskRepository>(),
      calendarEventRepository: sl<CalendarEventRepository>(),
      habitRepository: sl<HabitRepository>(),
      journalRepository: sl<JournalRepository>(),
      transactionRepository: sl<TransactionRepository>(),
      medicineRepository: sl<MedicineRepository>(),
      pomodoroRepository: sl<PomodoroRepository>(),
      notificationService: sl<NotificationService>(),
    ),
  );
}
