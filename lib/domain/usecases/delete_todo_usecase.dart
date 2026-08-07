import '../repositories/todo_repository.dart';

class DeleteTodoDataUseCase {
  final TodoRepository _todoRepository;

  DeleteTodoDataUseCase(this._todoRepository);

  Future<void> execute(String id) => _todoRepository.deleteTodo(id);
}
