import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/calendar/providers/calendar_provider.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:note_alarm_app/features/journal/providers/journals_provider.dart';
import 'package:note_alarm_app/features/medicine/providers/medicines_provider.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/pomodoro/providers/pomodoro_provider.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/features/settings/providers/settings_provider.dart';
import 'package:note_alarm_app/features/settings/providers/theme_provider.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:provider/provider.dart';

/// Reloads all feature providers after a backup import.
abstract final class AppDataReloader {
  static Future<void> reloadAll(BuildContext context) async {
    final notes = context.read<NotesProvider>();
    final reminders = context.read<RemindersProvider>();
    final alarms = context.read<AlarmsProvider>();
    final tasks = context.read<TasksProvider>();
    final calendar = context.read<CalendarProvider>();
    final habits = context.read<HabitsProvider>();
    final journals = context.read<JournalsProvider>();
    final expenses = context.read<ExpensesProvider>();
    final medicines = context.read<MedicinesProvider>();
    final pomodoro = context.read<PomodoroProvider>();
    final settings = context.read<SettingsProvider>();
    final theme = context.read<ThemeProvider>();

    await Future.wait([
      notes.load(),
      reminders.load(),
      alarms.load(),
      tasks.load(),
      calendar.load(),
      habits.load(),
      journals.load(),
      expenses.load(),
      medicines.load(),
      pomodoro.load(),
      settings.load(),
    ]);

    theme.applyThemeMode(settings.settings.themeMode);
  }
}
