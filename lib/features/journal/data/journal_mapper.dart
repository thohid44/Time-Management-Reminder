import 'package:note_alarm_app/core/database/collections/journal_entry_entity.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';

abstract final class JournalMapper {
  static JournalEntry toDomain(JournalEntryEntity entity) {
    return JournalEntry(
      id: entity.entryId,
      date: entity.date,
      content: entity.content,
      mood: JournalMood.values.firstWhere(
        (e) => e.name == entity.mood,
        orElse: () => JournalMood.neutral,
      ),
      hasImage: entity.hasImage || (entity.imagePath?.isNotEmpty ?? false),
      hasVoice: entity.hasVoice || (entity.voicePath?.isNotEmpty ?? false),
      imagePath: entity.imagePath,
      voicePath: entity.voicePath,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  static JournalEntryEntity toEntity(JournalEntry entry, {int? isarId}) {
    final entity = JournalEntryEntity()
      ..entryId = entry.id
      ..date = entry.date
      ..content = entry.content
      ..mood = entry.mood.name
      ..hasImage = entry.hasImage
      ..hasVoice = entry.hasVoice
      ..imagePath = entry.imagePath
      ..voicePath = entry.voicePath
      ..createdAt = entry.createdAt
      ..updatedAt = entry.updatedAt ?? entry.createdAt;

    if (isarId != null) entity.id = isarId;
    return entity;
  }
}
