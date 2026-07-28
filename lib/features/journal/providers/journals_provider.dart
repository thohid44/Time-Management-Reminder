import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/journal/data/journal_repository.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uuid/uuid.dart';

class JournalsProvider extends ChangeNotifier {
  JournalsProvider({
    List<JournalEntry>? initialEntries,
    JournalRepository? repository,
  }) : _repository = repository {
    if (initialEntries != null) {
      _entries.addAll(initialEntries);
    } else if (repository == null) {
      _entries.addAll(_seedEntries);
    }
  }

  static const _uuid = Uuid();

  final JournalRepository? _repository;
  final List<JournalEntry> _entries = [];
  String _searchQuery = '';
  String? _errorMessage;

  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.getAll();
    result.when(
      success: (items) {
        _entries
          ..clear()
          ..addAll(items);
        notifyListeners();
      },
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  List<JournalEntry> get searchableEntries =>
      List<JournalEntry>.unmodifiable(_entries);

  List<JournalEntry> get entries {
    var result = List<JournalEntry>.from(_entries);
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((e) {
        return e.content.toLowerCase().contains(q) ||
            JournalMoodConstants.label(e.mood).toLowerCase().contains(q);
      }).toList();
    }
    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  List<JournalDateGroup> get groupedEntries {
    final groups = <DateTime, List<JournalEntry>>{};
    for (final entry in entries) {
      groups.putIfAbsent(entry.dateOnly, () => []).add(entry);
    }
    return groups.entries.map((e) {
      return JournalDateGroup(date: e.key, entries: e.value);
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  /// Calendar markers — days that have journal entries.
  Set<DateTime> get entryDays =>
      _entries.map((e) => e.dateOnly).toSet();

  List<JournalEntry> entriesForDay(DateTime day) {
    return _entries.where((e) => isSameDay(e.dateOnly, day)).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  int get totalCount => _entries.length;

  JournalEntry? getById(String id) {
    try {
      return _entries.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  JournalEntry? getTodayEntry() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    try {
      return _entries.firstWhere((e) => e.dateOnly == today);
    } catch (_) {
      return null;
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  JournalEntry addEntry(JournalEntry entry) {
    _entries.insert(0, entry);
    notifyListeners();
    unawaited(_persist(entry));
    return entry;
  }

  JournalEntry createEntry({
    required DateTime date,
    required String content,
    required JournalMood mood,
    bool hasImage = false,
    bool hasVoice = false,
    String? imagePath,
    String? voicePath,
  }) {
    final now = DateTime.now();
    return addEntry(
      JournalEntry(
        id: _uuid.v4(),
        date: date,
        content: content,
        mood: mood,
        hasImage: hasImage,
        hasVoice: hasVoice,
        imagePath: imagePath,
        voicePath: voicePath,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  void updateEntry(JournalEntry entry) {
    final index = _entries.indexWhere((e) => e.id == entry.id);
    if (index == -1) return;
    final updated = entry.copyWith(updatedAt: DateTime.now());
    _entries[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  Future<void> _persist(JournalEntry entry) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.upsert(entry);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.delete(id);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  static DateTime _at(int dayOffset, int hour, int minute) {
    final now = DateTime.now();
    final base = DateTime(now.year, now.month, now.day);
    final day = base.add(Duration(days: dayOffset));
    return DateTime(day.year, day.month, day.day, hour, minute);
  }

  static final List<JournalEntry> _seedEntries = [
    JournalEntry(
      id: 'journal-1',
      date: _at(0, 21, 30),
      mood: JournalMood.happy,
      content:
          'Productive day! Finished the reminder module and started on habits. '
          'Feeling good about the progress on Productivity Pro.\n\n'
          'Grateful for: morning coffee, a clear focus block, and finishing ahead of schedule.',
      hasImage: true,
      createdAt: _at(0, 21, 30),
      updatedAt: _at(0, 21, 30),
    ),
    JournalEntry(
      id: 'journal-2',
      date: _at(-1, 22, 0),
      mood: JournalMood.neutral,
      content:
          'Mixed day. Good progress on UI polish but got distracted in the afternoon. '
          'Need to block social media during deep work sessions tomorrow.',
      createdAt: _at(-1, 22, 0),
      updatedAt: _at(-1, 22, 0),
    ),
    JournalEntry(
      id: 'journal-3',
      date: _at(-2, 20, 15),
      mood: JournalMood.amazing,
      content:
          'Completed Phase 4 Notes module! The grid/list toggle and hero animations '
          'look great. Team feedback was very positive during the demo.',
      hasVoice: true,
      createdAt: _at(-2, 20, 15),
      updatedAt: _at(-2, 20, 15),
    ),
    JournalEntry(
      id: 'journal-4',
      date: _at(-3, 19, 45),
      mood: JournalMood.stressed,
      content:
          'Deadline pressure today. Too many tabs open — notes, reminders, and design specs. '
          'Took a 10-minute walk and felt slightly better. Tomorrow: one module at a time.',
      createdAt: _at(-3, 19, 45),
      updatedAt: _at(-3, 19, 45),
    ),
    JournalEntry(
      id: 'journal-5',
      date: _at(-5, 21, 0),
      mood: JournalMood.sad,
      content:
          'Missed my workout streak. Not the end of the world, but I feel sluggish. '
          'Will restart tomorrow with a lighter session.',
      createdAt: _at(-5, 21, 0),
      updatedAt: _at(-5, 21, 0),
    ),
    JournalEntry(
      id: 'journal-6',
      date: _at(-7, 22, 30),
      mood: JournalMood.happy,
      content:
          'Weekend reflection: the app vision is coming together. '
          'Offline-first productivity suite feels like the right direction. '
          'Excited for calendar and todo modules next week.',
      hasImage: true,
      hasVoice: true,
      createdAt: _at(-7, 22, 30),
      updatedAt: _at(-7, 22, 30),
    ),
  ];
}
