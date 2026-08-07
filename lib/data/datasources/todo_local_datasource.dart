import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/todo_data_model.dart';

abstract class TodoScreenLocalDataSource {
  Future<List<TodoDataModel>> getAllTodos();

  Future<void> saveTodoLocally(TodoDataModel todo);

  Future<void> updateTodoLocally(TodoDataModel todo);

  Future<void> deleteTodoLocally(String id);
}

class TodoLocalDataSourceImpl implements TodoScreenLocalDataSource {
  static const String _storageKey = 'letmegrab_todo';
  final FlutterSecureStorage _storage;

  TodoLocalDataSourceImpl({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  @override
  Future<List<TodoDataModel>> getAllTodos() async {
    final String? rawJson = await _storage.read(key: _storageKey);
    if (rawJson == null || rawJson.isEmpty) {
      return [];
    }
    final List<dynamic> decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((e) => TodoDataModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveTodoLocally(TodoDataModel todo) async {
    final todos = await getAllTodos();
    todos.removeWhere((e) => e.id == todo.id);
    todos.add(todo);
    await _persist(todos);
  }

  @override
  Future<void> updateTodoLocally(TodoDataModel todo) async {
    await saveTodoLocally(todo);
  }

  @override
  Future<void> deleteTodoLocally(String id) async {
    final todos = await getAllTodos();
    todos.removeWhere((e) => e.id == id);
    await _persist(todos);
  }

  Future<void> _persist(List<TodoDataModel> todos) async {
    final String jsonString = jsonEncode(todos.map((e) => e.toMap()).toList());
    await _storage.write(key: _storageKey, value: jsonString);
  }
}
