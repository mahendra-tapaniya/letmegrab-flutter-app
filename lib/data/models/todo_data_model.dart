import '../../domain/entities/todo_data_entity.dart';

class TodoDataModel extends TodoDataEntity {
  const TodoDataModel({
    required super.id,
    required super.title,
    required super.description,
    required super.targetDurationSec,
    super.elapsedSec,
    super.status,
    super.isTodoRunning,
  });

  factory TodoDataModel.fromMap(Map<String, dynamic> map) {
    return TodoDataModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      targetDurationSec: map['targetDurationSec'] as int,
      elapsedSec: map['elapsedSec'] as int? ?? 0,
      status: TodoStatusEnum.values[map['status'] as int? ?? 0],
      isTodoRunning: (map['isRunning'] as int? ?? 0) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'targetDurationSec': targetDurationSec,
      'elapsedSec': elapsedSec,
      'status': status.index,
      'isRunning': isTodoRunning ? 1 : 0,
    };
  }

  factory TodoDataModel.fromEntity(TodoDataEntity entity) {
    return TodoDataModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      targetDurationSec: entity.targetDurationSec,
      elapsedSec: entity.elapsedSec,
      status: entity.status,
      isTodoRunning: entity.isTodoRunning,
    );
  }
}
