import 'package:isar_community/isar.dart';

part 'note_entity.g.dart';

@collection
class NoteEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String noteId;

  @Index(caseSensitive: false)
  late String title;

  late String content;

  @Index(caseSensitive: false)
  late String category;

  late List<String> tags;

  late int colorValue;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;

  @Index()
  late bool isPinned;

  @Index()
  late bool isFavorite;

  late bool isLocked;

  late bool isChecklist;

  late bool hasRichText;

  late bool hasVoice;

  late bool hasImage;

  late bool hasPdf;

  @Index()
  late bool isArchived;

  @Index()
  late bool isTrashed;

  String? linkedAlarmId;

  String? imagePath;

  String? voicePath;

  String? pdfPath;

  DateTime? trashedAt;
}
