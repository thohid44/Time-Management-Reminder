import 'package:note_alarm_app/core/database/collections/task_entity.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';

abstract final class TaskMapper {
  static Task toDomain(TaskEntity entity) {
    return Task(
      id: entity.taskId,
      title: entity.title,
      priority: TaskPriority.values.firstWhere(
        (e) => e.name == entity.priority,
        orElse: () => TaskPriority.medium,
      ),
      category: entity.category,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      dueDate: entity.dueDate,
      isCompleted: entity.isCompleted,
      progress: entity.progress,
      repeat: TaskRepeat.values.firstWhere(
        (e) => e.name == entity.repeat,
        orElse: () => TaskRepeat.none,
      ),
      isArchived: entity.isArchived,
    );
  }

  static TaskEntity toEntity(Task task, {int? isarId}) {
    final entity = TaskEntity()
      ..taskId = task.id
      ..title = task.title
      ..priority = task.priority.name
      ..category = task.category
      ..createdAt = task.createdAt
      ..updatedAt = task.updatedAt ?? task.createdAt
      ..dueDate = task.dueDate
      ..isCompleted = task.isCompleted
      ..progress = task.progress
      ..repeat = task.repeat.name
      ..isArchived = task.isArchived;

    if (isarId != null) {
      entity.id = isarId;
    }
    return entity;
  }
}
