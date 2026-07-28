import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/calendar/data/calendar_event_repository.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uuid/uuid.dart';

class CalendarProvider extends ChangeNotifier {
  CalendarProvider({
    List<CalendarEvent>? initialEvents,
    CalendarEventRepository? repository,
  }) : _repository = repository {
    if (initialEvents != null) {
      _events.addAll(initialEvents);
    } else if (repository == null) {
      _events.addAll(_seedEvents);
    }
    _selectedDate = _dateOnly(DateTime.now());
    _focusedDay = _selectedDate;
  }

  static const _uuid = Uuid();

  final CalendarEventRepository? _repository;
  final List<CalendarEvent> _events = [];
  late DateTime _selectedDate;
  late DateTime _focusedDay;
  CalendarFormat _format = CalendarFormat.month;
  String? _errorMessage;

  DateTime get selectedDate => _selectedDate;
  DateTime get focusedDay => _focusedDay;
  CalendarFormat get format => _format;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.getAll();
    result.when(
      success: (items) {
        _events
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

  List<CalendarEvent> get allEvents => List.unmodifiable(_events);

  List<CalendarEvent> get selectedDayEvents {
    final events = eventsForDay(_selectedDate);
    events.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return events;
  }

  int get selectedDayEventCount => selectedDayEvents.length;

  List<CalendarEvent> get todayEvents {
    final today = _dateOnly(DateTime.now());
    final events = eventsForDay(today);
    events.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return events;
  }

  List<CalendarEvent> get upcomingEvents {
    final today = _dateOnly(DateTime.now());
    final events = _events
        .where((e) => e.dateOnly.isAfter(today) || isSameDay(e.dateOnly, today))
        .where((e) => e.dateTime.isAfter(DateTime.now()))
        .toList();
    events.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return events;
  }

  List<CalendarEvent> monthlyEvents(DateTime month) {
    return _events
        .where((e) => e.date.year == month.year && e.date.month == month.month)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  CalendarEvent? getById(String id) {
    try {
      return _events.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  List<CalendarEvent> eventsForDay(DateTime day) {
    return _events.where((e) => isSameDay(e.dateOnly, day)).toList();
  }

  Set<DateTime> get eventDays {
    return _events.map((e) => e.dateOnly).toSet();
  }

  void setSelectedDate(DateTime date) {
    _selectedDate = _dateOnly(date);
    notifyListeners();
  }

  void setFocusedDay(DateTime day) {
    _focusedDay = _dateOnly(day);
    notifyListeners();
  }

  void onDaySelected(DateTime selected, DateTime focused) {
    _selectedDate = _dateOnly(selected);
    _focusedDay = _dateOnly(focused);
    notifyListeners();
  }

  void setFormat(CalendarFormat format) {
    _format = format;
    notifyListeners();
  }

  void goToToday() {
    final today = _dateOnly(DateTime.now());
    _selectedDate = today;
    _focusedDay = today;
    notifyListeners();
  }

  CalendarEvent createEvent({
    required String title,
    required DateTime date,
    required TimeOfDay time,
    CalendarEventType type = CalendarEventType.event,
    String? description,
    String? location,
    Color? color,
  }) {
    final now = DateTime.now();
    final event = CalendarEvent(
      id: _uuid.v4(),
      title: title,
      date: _dateOnly(date),
      time: time,
      color: color ?? CalendarEventConstants.colorForType(type),
      type: type,
      description: description,
      location: location,
      createdAt: now,
      updatedAt: now,
    );
    _events.add(event);
    notifyListeners();
    unawaited(_persist(event));
    return event;
  }

  void updateEvent(CalendarEvent event) {
    final index = _events.indexWhere((e) => e.id == event.id);
    if (index == -1) return;
    final updated = event.copyWith(updatedAt: DateTime.now());
    _events[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  void deleteEvent(String id) {
    _events.removeWhere((e) => e.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  Future<void> _persist(CalendarEvent event) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.upsert(event);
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

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime _at(int dayOffset, int hour, int minute) {
    final now = DateTime.now();
    final base = DateTime(now.year, now.month, now.day);
    final day = base.add(Duration(days: dayOffset));
    return DateTime(day.year, day.month, day.day, hour, minute);
  }

  static final List<CalendarEvent> _seedEvents = [
    CalendarEvent(
      id: 'cal-1',
      title: 'Team standup',
      date: _at(0, 9, 30),
      time: const TimeOfDay(hour: 9, minute: 30),
      color: CalendarEventConstants.colorForType(CalendarEventType.event),
      type: CalendarEventType.event,
      description: 'Daily sync with the product team.',
      location: 'Zoom',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-2',
      title: 'Submit project report',
      date: _at(0, 14, 0),
      time: const TimeOfDay(hour: 14, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.task),
      type: CalendarEventType.task,
      description: 'Finalize Q2 progress summary and send to manager.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-3',
      title: 'Call dentist',
      date: _at(0, 17, 30),
      time: const TimeOfDay(hour: 17, minute: 30),
      color: CalendarEventConstants.colorForType(CalendarEventType.reminder),
      type: CalendarEventType.reminder,
      description: 'Confirm appointment for next week.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-4',
      title: 'Grocery shopping',
      date: _at(1, 10, 0),
      time: const TimeOfDay(hour: 10, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.reminder),
      type: CalendarEventType.reminder,
      description: 'Milk, eggs, vegetables, and fruits.',
      location: 'City Mart',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-5',
      title: 'Design review',
      date: _at(1, 15, 0),
      time: const TimeOfDay(hour: 15, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.event),
      type: CalendarEventType.event,
      description: 'Review new onboarding flow mockups.',
      location: 'Conference Room B',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-6',
      title: 'Finish reading chapter 4',
      date: _at(2, 20, 0),
      time: const TimeOfDay(hour: 20, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.task),
      type: CalendarEventType.task,
      description: 'Atomic Habits — notes for journal entry.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-7',
      title: 'Pay electricity bill',
      date: _at(3, 11, 0),
      time: const TimeOfDay(hour: 11, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.reminder),
      type: CalendarEventType.reminder,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-8',
      title: 'Birthday dinner',
      date: _at(5, 19, 0),
      time: const TimeOfDay(hour: 19, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.event),
      type: CalendarEventType.event,
      description: 'Reservation under Rahul.',
      location: 'Spice Garden',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-9',
      title: 'Morning workout',
      date: _at(-1, 7, 0),
      time: const TimeOfDay(hour: 7, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.task),
      type: CalendarEventType.task,
      description: '30 min cardio + stretching.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-10',
      title: 'Weekly planning',
      date: _at(7, 8, 0),
      time: const TimeOfDay(hour: 8, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.event),
      type: CalendarEventType.event,
      description: 'Plan goals, tasks, and habits for the week.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-11',
      title: 'Refill medicine',
      date: _at(-3, 16, 0),
      time: const TimeOfDay(hour: 16, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.reminder),
      type: CalendarEventType.reminder,
      location: 'Apollo Pharmacy',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    CalendarEvent(
      id: 'cal-12',
      title: 'Client presentation',
      date: _at(10, 13, 0),
      time: const TimeOfDay(hour: 13, minute: 0),
      color: CalendarEventConstants.colorForType(CalendarEventType.event),
      type: CalendarEventType.event,
      description: 'Demo Productivity Pro prototype.',
      location: 'Client Office',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];
}
