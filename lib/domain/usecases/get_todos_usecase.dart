import '../entities/todo_data_entity.dart';
import '../repositories/todo_repository.dart';

class GetTodoDataUseCase {
  final TodoRepository _todoRepository;

  GetTodoDataUseCase(this._todoRepository);

  Future<List<TodoDataEntity>> execute() => _todoRepository.getTodos();
}
