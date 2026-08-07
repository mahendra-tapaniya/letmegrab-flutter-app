import '../../domain/entities/todo_data_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_datasource.dart';
import '../models/todo_data_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoScreenLocalDataSource _todoScreenLocalDataSource;

  TodoRepositoryImpl(this._todoScreenLocalDataSource);

  @override
  Future<List<TodoDataEntity>> getTodos() async {
    final models = await _todoScreenLocalDataSource.getAllTodos();
    return List<TodoDataEntity>.from(models);
  }

  @override
  Future<void> saveTodo(TodoDataEntity todoDataEntity) async {
    await _todoScreenLocalDataSource.saveTodoLocally(
      TodoDataModel.fromEntity(todoDataEntity),
    );
  }

  @override
  Future<void> updateTodo(TodoDataEntity todoDataEntity) async {
    await _todoScreenLocalDataSource.updateTodoLocally(
      TodoDataModel.fromEntity(todoDataEntity),
    );
  }

  @override
  Future<void> deleteTodo(String id) async {
    await _todoScreenLocalDataSource.deleteTodoLocally(id);
  }
}
