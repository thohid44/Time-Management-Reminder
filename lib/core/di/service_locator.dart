import 'package:get_it/get_it.dart';
import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/services/attachment_service.dart';
import 'package:note_alarm_app/core/services/backup_service.dart';
import 'package:note_alarm_app/core/services/notification_service.dart';
import 'package:note_alarm_app/core/services/permission_service.dart';
import 'package:note_alarm_app/features/alarm/data/alarm_repository.dart';
import 'package:note_alarm_app/features/calendar/data/calendar_event_repository.dart';
import 'package:note_alarm_app/features/expense/data/transaction_repository.dart';
import 'package:note_alarm_app/features/habit/data/habit_repository.dart';
import 'package:note_alarm_app/features/journal/data/journal_repository.dart';
import 'package:note_alarm_app/features/medicine/data/medicine_repository.dart';
import 'package:note_alarm_app/features/notes/data/note_repository.dart';
import 'package:note_alarm_app/features/onboarding/data/onboarding_repository.dart';
import 'package:note_alarm_app/features/pomodoro/data/pomodoro_repository.dart';
import 'package:note_alarm_app/features/reminder/data/reminder_repository.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:note_alarm_app/features/todo/data/task_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt sl = GetIt.instance;

/// Registers core services and feature repositories.
Future<void> setupServiceLocator() async {
  if (sl.isRegistered<DatabaseService>()) {
    return;
  }

  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(prefs);

  sl.registerLazySingleton<DatabaseService>(() => DatabaseService());
  sl.registerLazySingleton<PermissionService>(() => PermissionService());
  sl.registerLazySingleton<AttachmentService>(() => AttachmentService());
  sl.registerLazySingleton<NotificationService>(() => NotificationService());
  sl.registerLazySingleton<BackupService>(
    () => BackupService(sl<DatabaseService>()),
  );

  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepository(sl<SharedPreferences>()),
  );
  sl.registerLazySingleton<ReminderRepository>(
    () => ReminderRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<AlarmRepository>(
    () => AlarmRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<CalendarEventRepository>(
    () => CalendarEventRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<HabitRepository>(
    () => HabitRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<JournalRepository>(
    () => JournalRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<MedicineRepository>(
    () => MedicineRepository(sl<DatabaseService>()),
  );
  sl.registerLazySingleton<PomodoroRepository>(
    () => PomodoroRepository(sl<DatabaseService>()),
  );
}
