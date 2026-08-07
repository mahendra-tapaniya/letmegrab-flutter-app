import '../entities/todo_data_entity.dart';
import '../repositories/todo_repository.dart';

class UpdateUserTodoUseCase {
  final TodoRepository _todoRepository;

  UpdateUserTodoUseCase(this._todoRepository);

  Future<void> execute(TodoDataEntity todo) => _todoRepository.updateTodo(todo);
}
