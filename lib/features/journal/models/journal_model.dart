import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum JournalMood { amazing, happy, neutral, sad, stressed }

class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.date,
    required this.content,
    required this.mood,
    this.hasImage = false,
    this.hasVoice = false,
    this.imagePath,
    this.voicePath,
    required this.createdAt,
    this.updatedAt,
  });

  final String id;
  final DateTime date;
  final String content;
  final JournalMood mood;
  final bool hasImage;
  final bool hasVoice;
  final String? imagePath;
  final String? voicePath;
  final DateTime createdAt;
  final DateTime? updatedAt;

  DateTime get dateOnly => DateTime(date.year, date.month, date.day);

  String get preview {
    final text = content.trim();
    if (text.length <= 120) return text;
    return '${text.substring(0, 120)}...';
  }

  String get formattedDate => DateFormat('EEEE, MMMM d, yyyy').format(date);

  String get formattedTime => DateFormat.jm().format(date);

  JournalEntry copyWith({
    String? id,
    DateTime? date,
    String? content,
    JournalMood? mood,
    bool? hasImage,
    bool? hasVoice,
    String? imagePath,
    String? voicePath,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool clearImagePath = false,
    bool clearVoicePath = false,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      content: content ?? this.content,
      mood: mood ?? this.mood,
      hasImage: hasImage ?? this.hasImage,
      hasVoice: hasVoice ?? this.hasVoice,
      imagePath: clearImagePath ? null : (imagePath ?? this.imagePath),
      voicePath: clearVoicePath ? null : (voicePath ?? this.voicePath),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

abstract final class JournalMoodConstants {
  static String emoji(JournalMood mood) {
    switch (mood) {
      case JournalMood.amazing:
        return '😄';
      case JournalMood.happy:
        return '🙂';
      case JournalMood.neutral:
        return '😐';
      case JournalMood.sad:
        return '😔';
      case JournalMood.stressed:
        return '😰';
    }
  }

  static String label(JournalMood mood) {
    switch (mood) {
      case JournalMood.amazing:
        return 'Amazing';
      case JournalMood.happy:
        return 'Happy';
      case JournalMood.neutral:
        return 'Neutral';
      case JournalMood.sad:
        return 'Sad';
      case JournalMood.stressed:
        return 'Stressed';
    }
  }

  static Color color(JournalMood mood) {
    switch (mood) {
      case JournalMood.amazing:
        return const Color(0xFF22C55E);
      case JournalMood.happy:
        return const Color(0xFF14B8A6);
      case JournalMood.neutral:
        return const Color(0xFF94A3B8);
      case JournalMood.sad:
        return const Color(0xFF6366F1);
      case JournalMood.stressed:
        return const Color(0xFFF59E0B);
    }
  }
}

class JournalDateGroup {
  const JournalDateGroup({
    required this.date,
    required this.entries,
  });

  final DateTime date;
  final List<JournalEntry> entries;

  String get headerLabel {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    if (date == today) return 'Today';
    if (date == today.subtract(const Duration(days: 1))) return 'Yesterday';
    return DateFormat('EEEE, MMMM d').format(date);
  }
}
