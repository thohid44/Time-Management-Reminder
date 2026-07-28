import 'package:flutter/material.dart';

enum NoteFilter { all, pinned, recent, favorite }

enum NoteSort {
  recentlyUpdated,
  recentlyAdded,
  titleAsc,
  titleDesc,
}

class Note {
  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.tags,
    required this.color,
    required this.createdAt,
    required this.updatedAt,
    this.isPinned = false,
    this.isFavorite = false,
    this.isLocked = false,
    this.isChecklist = false,
    this.hasRichText = false,
    this.hasVoice = false,
    this.hasImage = false,
    this.hasPdf = false,
    this.isArchived = false,
    this.isTrashed = false,
    this.linkedAlarmId,
    this.imagePath,
    this.voicePath,
    this.pdfPath,
    this.trashedAt,
  });

  final String id;
  final String title;
  final String content;
  final String category;
  final List<String> tags;
  final Color color;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned;
  final bool isFavorite;
  final bool isLocked;
  final bool isChecklist;
  final bool hasRichText;
  final bool hasVoice;
  final bool hasImage;
  final bool hasPdf;
  final bool isArchived;
  final bool isTrashed;
  final String? linkedAlarmId;
  final String? imagePath;
  final String? voicePath;
  final String? pdfPath;
  final DateTime? trashedAt;

  String get preview {
    final text = content.trim();
    if (text.isEmpty) return 'No content';
    return text.length > 120 ? '${text.substring(0, 120)}...' : text;
  }

  Note copyWith({
    String? id,
    String? title,
    String? content,
    String? category,
    List<String>? tags,
    Color? color,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPinned,
    bool? isFavorite,
    bool? isLocked,
    bool? isChecklist,
    bool? hasRichText,
    bool? hasVoice,
    bool? hasImage,
    bool? hasPdf,
    bool? isArchived,
    bool? isTrashed,
    String? linkedAlarmId,
    String? imagePath,
    String? voicePath,
    String? pdfPath,
    DateTime? trashedAt,
    bool clearLinkedAlarmId = false,
    bool clearImagePath = false,
    bool clearVoicePath = false,
    bool clearPdfPath = false,
    bool clearTrashedAt = false,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPinned: isPinned ?? this.isPinned,
      isFavorite: isFavorite ?? this.isFavorite,
      isLocked: isLocked ?? this.isLocked,
      isChecklist: isChecklist ?? this.isChecklist,
      hasRichText: hasRichText ?? this.hasRichText,
      hasVoice: hasVoice ?? this.hasVoice,
      hasImage: hasImage ?? this.hasImage,
      hasPdf: hasPdf ?? this.hasPdf,
      isArchived: isArchived ?? this.isArchived,
      isTrashed: isTrashed ?? this.isTrashed,
      linkedAlarmId:
          clearLinkedAlarmId ? null : (linkedAlarmId ?? this.linkedAlarmId),
      imagePath: clearImagePath ? null : (imagePath ?? this.imagePath),
      voicePath: clearVoicePath ? null : (voicePath ?? this.voicePath),
      pdfPath: clearPdfPath ? null : (pdfPath ?? this.pdfPath),
      trashedAt: clearTrashedAt ? null : (trashedAt ?? this.trashedAt),
    );
  }
}

abstract final class NoteColors {
  static const List<Color> presets = [
    Color(0xFF4F46E5),
    Color(0xFF14B8A6),
    Color(0xFFF59E0B),
    Color(0xFFEC4899),
    Color(0xFF8B5CF6),
    Color(0xFF22C55E),
  ];

  static const List<String> categories = [
    'Work',
    'Personal',
    'Ideas',
    'Shopping',
    'Study',
    'Other',
  ];
}
