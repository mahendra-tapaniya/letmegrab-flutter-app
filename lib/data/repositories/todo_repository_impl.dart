import '../../domain/entities/todo_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_local_datasource.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource _dataSource;

  TodoRepositoryImpl(this._dataSource);

  @override
  Future<List<TodoEntity>> getTodos() async {
    final models = await _dataSource.getTodos();
    // Explicitly cast to growable List<TodoEntity> to avoid generic runtime mismatch
    return List<TodoEntity>.from(models);
  }

  @override
  Future<void> saveTodo(TodoEntity todo) async {
    await _dataSource.saveTodo(TodoModel.fromEntity(todo));
  }

  @override
  Future<void> updateTodo(TodoEntity todo) async {
    await _dataSource.updateTodo(TodoModel.fromEntity(todo));
  }

  @override
  Future<void> deleteTodo(String id) async {
    await _dataSource.deleteTodo(id);
  }
}
