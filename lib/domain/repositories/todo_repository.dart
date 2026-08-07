import '../entities/todo_data_entity.dart';

abstract class TodoRepository {
  Future<List<TodoDataEntity>> getTodos();

  Future<void> saveTodo(TodoDataEntity todoDataEntity);

  Future<void> updateTodo(TodoDataEntity todoDataEntity);

  Future<void> deleteTodo(String id);
}
