import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';
import 'package:note_alarm_app/routes/route_names.dart';

enum GlobalSearchModule {
  notes,
  reminders,
  tasks,
  habits,
  journals,
  expenses,
  medicines,
  alarms,
  calendar,
}

class GlobalSearchHit {
  const GlobalSearchHit({
    required this.module,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });

  final GlobalSearchModule module;
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
}

/// Aggregates in-memory matches across modules without mutating feature filters.
abstract final class GlobalSearchIndex {
  static List<GlobalSearchHit> search({
    required String query,
    required List<Note> notes,
    required List<Reminder> reminders,
    required List<Task> tasks,
    required List<Habit> habits,
    required List<JournalEntry> journals,
    required List<Transaction> transactions,
    required List<Medicine> medicines,
    required List<Alarm> alarms,
    required List<CalendarEvent> events,
  }) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];

    final hits = <GlobalSearchHit>[];

    for (final note in notes) {
      if (_matches(q, [note.title, note.content, note.category, ...note.tags])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.notes,
            id: note.id,
            title: note.title.isEmpty ? 'Untitled note' : note.title,
            subtitle: note.category,
            icon: Icons.sticky_note_2_rounded,
            route: '${RouteNames.notes}/${note.id}',
          ),
        );
      }
    }

    for (final reminder in reminders) {
      if (_matches(q, [reminder.title, reminder.description, reminder.category])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.reminders,
            id: reminder.id,
            title: reminder.title,
            subtitle: reminder.category,
            icon: Icons.notifications_active_rounded,
            route: '${RouteNames.reminder}/${reminder.id}',
          ),
        );
      }
    }

    for (final task in tasks) {
      if (_matches(q, [task.title, task.category])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.tasks,
            id: task.id,
            title: task.title,
            subtitle: task.category,
            icon: Icons.checklist_rounded,
            route: '${RouteNames.todo}/${task.id}/edit',
          ),
        );
      }
    }

    for (final habit in habits) {
      if (_matches(q, [habit.name])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.habits,
            id: habit.id,
            title: habit.name,
            subtitle: habit.frequency.name,
            icon: Icons.track_changes_rounded,
            route: '${RouteNames.habit}/${habit.id}',
          ),
        );
      }
    }

    for (final entry in journals) {
      if (_matches(q, [entry.content, JournalMoodConstants.label(entry.mood)])) {
        final preview = entry.preview;
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.journals,
            id: entry.id,
            title: preview.isEmpty ? 'Journal entry' : preview,
            subtitle: entry.formattedDate,
            icon: Icons.menu_book_rounded,
            route: '${RouteNames.journal}/${entry.id}',
          ),
        );
      }
    }

    for (final tx in transactions) {
      if (_matches(q, [tx.title, tx.category])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.expenses,
            id: tx.id,
            title: tx.title,
            subtitle: '${tx.category} · ${tx.amount}',
            icon: Icons.account_balance_wallet_rounded,
            route: '${RouteNames.expense}/${tx.id}/edit',
          ),
        );
      }
    }

    for (final med in medicines) {
      if (_matches(q, [med.name, med.dosage, med.notes ?? ''])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.medicines,
            id: med.id,
            title: med.name,
            subtitle: med.dosage,
            icon: Icons.medication_rounded,
            route: '${RouteNames.medicine}/${med.id}/edit',
          ),
        );
      }
    }

    for (final alarm in alarms) {
      if (_matches(q, [alarm.label])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.alarms,
            id: alarm.id,
            title: alarm.label.isEmpty ? 'Alarm' : alarm.label,
            subtitle:
                '${alarm.time.hour.toString().padLeft(2, '0')}:${alarm.time.minute.toString().padLeft(2, '0')} · ${alarm.repeatLabel}',
            icon: Icons.alarm_rounded,
            route: '${RouteNames.alarm}/${alarm.id}/edit',
          ),
        );
      }
    }

    for (final event in events) {
      if (_matches(q, [
        event.title,
        event.description ?? '',
        event.location ?? '',
      ])) {
        hits.add(
          GlobalSearchHit(
            module: GlobalSearchModule.calendar,
            id: event.id,
            title: event.title,
            subtitle: event.location ?? event.type.name,
            icon: Icons.event_rounded,
            route: RouteNames.calendar,
          ),
        );
      }
    }

    return hits;
  }

  static bool _matches(String q, List<String> fields) {
    return fields.any((f) => f.toLowerCase().contains(q));
  }

  static String moduleLabel(GlobalSearchModule module) {
    switch (module) {
      case GlobalSearchModule.notes:
        return 'Notes';
      case GlobalSearchModule.reminders:
        return 'Reminders';
      case GlobalSearchModule.tasks:
        return 'Tasks';
      case GlobalSearchModule.habits:
        return 'Habits';
      case GlobalSearchModule.journals:
        return 'Journal';
      case GlobalSearchModule.expenses:
        return 'Expenses';
      case GlobalSearchModule.medicines:
        return 'Medicine';
      case GlobalSearchModule.alarms:
        return 'Alarms';
      case GlobalSearchModule.calendar:
        return 'Calendar';
    }
  }
}
