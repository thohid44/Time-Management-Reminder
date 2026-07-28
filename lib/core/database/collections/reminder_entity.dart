import 'package:isar_community/isar.dart';

part 'reminder_entity.g.dart';

@collection
class ReminderEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String reminderId;

  @Index(caseSensitive: false)
  late String title;

  late String description;

  @Index()
  late DateTime dateTime;

  /// ReminderRepeat name
  late String repeat;

  /// ReminderPriority name
  @Index()
  late String priority;

  @Index(caseSensitive: false)
  late String category;

  late int colorValue;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;

  String? location;

  late bool notificationEnabled;

  @Index()
  late bool isCompleted;

  @Index()
  late bool isArchived;

  late bool hasImage;

  late bool hasVoice;

  late bool hasPdf;

  String? imagePath;

  String? voicePath;

  String? pdfPath;
}
