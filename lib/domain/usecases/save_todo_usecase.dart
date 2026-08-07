import '../entities/todo_entity.dart';
import '../repositories/todo_repository.dart';

class SaveTodoUseCase {
  final TodoRepository _repository;

  SaveTodoUseCase(this._repository);

  Future<void> execute(TodoEntity todo) => _repository.saveTodo(todo);
}
