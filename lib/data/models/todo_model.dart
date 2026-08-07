import '../../domain/entities/todo_entity.dart';

class TodoModel extends TodoEntity {
  const TodoModel({
    required super.id,
    required super.title,
    required super.description,
    required super.targetDurationSeconds,
    super.elapsedSeconds,
    super.status,
    super.isRunning,
  });

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      targetDurationSeconds: map['targetDurationSeconds'] as int,
      elapsedSeconds: map['elapsedSeconds'] as int? ?? 0,
      status: TodoStatus.values[map['status'] as int? ?? 0],
      isRunning: (map['isRunning'] as int? ?? 0) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'targetDurationSeconds': targetDurationSeconds,
      'elapsedSeconds': elapsedSeconds,
      'status': status.index,
      'isRunning': isRunning ? 1 : 0,
    };
  }

  factory TodoModel.fromEntity(TodoEntity entity) {
    return TodoModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      targetDurationSeconds: entity.targetDurationSeconds,
      elapsedSeconds: entity.elapsedSeconds,
      status: entity.status,
      isRunning: entity.isRunning,
    );
  }
}
