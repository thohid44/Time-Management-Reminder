import 'package:isar_community/isar.dart';

part 'journal_entry_entity.g.dart';

@collection
class JournalEntryEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String entryId;

  @Index()
  late DateTime date;

  late String content;

  /// JournalMood name
  @Index()
  late String mood;

  late bool hasImage;

  late bool hasVoice;

  String? imagePath;

  String? voicePath;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;
}
