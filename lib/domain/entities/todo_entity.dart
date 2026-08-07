enum TodoStatus { todo, inProgress, done }

class TodoEntity {
  final String id;
  final String title;
  final String description;
  final int targetDurationSeconds;
  final int elapsedSeconds;
  final TodoStatus status;
  final bool isRunning;

  const TodoEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.targetDurationSeconds,
    this.elapsedSeconds = 0,
    this.status = TodoStatus.todo,
    this.isRunning = false,
  });

  TodoEntity copyWith({
    String? id,
    String? title,
    String? description,
    int? targetDurationSeconds,
    int? elapsedSeconds,
    TodoStatus? status,
    bool? isRunning,
  }) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      targetDurationSeconds:
          targetDurationSeconds ?? this.targetDurationSeconds,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      status: status ?? this.status,
      isRunning: isRunning ?? this.isRunning,
    );
  }
}
