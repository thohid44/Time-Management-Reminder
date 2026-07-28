import 'package:isar_community/isar.dart';

part 'task_entity.g.dart';

@collection
class TaskEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String taskId;

  @Index(caseSensitive: false)
  late String title;

  /// TaskPriority name
  @Index()
  late String priority;

  @Index(caseSensitive: false)
  late String category;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;

  @Index()
  DateTime? dueDate;

  @Index()
  late bool isCompleted;

  late double progress;

  /// TaskRepeat name
  late String repeat;

  @Index()
  late bool isArchived;
}
