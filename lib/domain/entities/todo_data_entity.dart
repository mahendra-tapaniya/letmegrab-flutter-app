enum TodoStatusEnum { todo, inProgress, done }

class TodoDataEntity {
  final String id;
  final String title;
  final String description;
  final int targetDurationSec;
  final int elapsedSec;
  final TodoStatusEnum status;
  final bool isTodoRunning;

  const TodoDataEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.targetDurationSec,
    this.elapsedSec = 0,
    this.status = TodoStatusEnum.todo,
    this.isTodoRunning = false,
  });

  TodoDataEntity copyWith({
    String? id,
    String? title,
    String? description,
    int? targetDurationSec,
    int? elapsedSec,
    TodoStatusEnum? status,
    bool? isTodoRunning,
  }) {
    return TodoDataEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      targetDurationSec: targetDurationSec ?? this.targetDurationSec,
      elapsedSec: elapsedSec ?? this.elapsedSec,
      status: status ?? this.status,
      isTodoRunning: isTodoRunning ?? this.isTodoRunning,
    );
  }
}
