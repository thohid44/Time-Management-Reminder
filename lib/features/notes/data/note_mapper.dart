import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/collections/note_entity.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';

abstract final class NoteMapper {
  static Note toDomain(NoteEntity entity) {
    return Note(
      id: entity.noteId,
      title: entity.title,
      content: entity.content,
      category: entity.category,
      tags: List<String>.from(entity.tags),
      color: Color(entity.colorValue),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isPinned: entity.isPinned,
      isFavorite: entity.isFavorite,
      isLocked: entity.isLocked,
      isChecklist: entity.isChecklist,
      hasRichText: entity.hasRichText,
      hasVoice: entity.hasVoice || (entity.voicePath?.isNotEmpty ?? false),
      hasImage: entity.hasImage || (entity.imagePath?.isNotEmpty ?? false),
      hasPdf: entity.hasPdf || (entity.pdfPath?.isNotEmpty ?? false),
      isArchived: entity.isArchived,
      isTrashed: entity.isTrashed,
      linkedAlarmId: entity.linkedAlarmId,
      imagePath: entity.imagePath,
      voicePath: entity.voicePath,
      pdfPath: entity.pdfPath,
      trashedAt: entity.trashedAt,
    );
  }

  static NoteEntity toEntity(Note note, {int? isarId}) {
    final entity = NoteEntity()
      ..noteId = note.id
      ..title = note.title
      ..content = note.content
      ..category = note.category
      ..tags = List<String>.from(note.tags)
      ..colorValue = note.color.toARGB32()
      ..createdAt = note.createdAt
      ..updatedAt = note.updatedAt
      ..isPinned = note.isPinned
      ..isFavorite = note.isFavorite
      ..isLocked = note.isLocked
      ..isChecklist = note.isChecklist
      ..hasRichText = note.hasRichText
      ..hasVoice = note.hasVoice
      ..hasImage = note.hasImage
      ..hasPdf = note.hasPdf
      ..isArchived = note.isArchived
      ..isTrashed = note.isTrashed
      ..linkedAlarmId = note.linkedAlarmId
      ..imagePath = note.imagePath
      ..voicePath = note.voicePath
      ..pdfPath = note.pdfPath
      ..trashedAt = note.trashedAt;

    if (isarId != null) {
      entity.id = isarId;
    }
    return entity;
  }
}
