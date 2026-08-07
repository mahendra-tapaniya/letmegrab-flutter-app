import '../entities/todo_data_entity.dart';
import '../repositories/todo_repository.dart';

class SaveTodoDataUseCase {
  final TodoRepository _todoRepository;

  SaveTodoDataUseCase(this._todoRepository);

  Future<void> execute(TodoDataEntity todo) => _todoRepository.saveTodo(todo);
}
