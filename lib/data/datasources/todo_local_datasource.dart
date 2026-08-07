import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/todo_model.dart';

abstract class TodoLocalDataSource {
  Future<List<TodoModel>> getTodos();

  Future<void> saveTodo(TodoModel todo);

  Future<void> updateTodo(TodoModel todo);

  Future<void> deleteTodo(String id);
}

class TodoLocalDataSourceImpl implements TodoLocalDataSource {
  static const String _storageKey = 'letmegrab_todo';
  final FlutterSecureStorage _storage;

  TodoLocalDataSourceImpl({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  @override
  Future<List<TodoModel>> getTodos() async {
    final String? rawJson = await _storage.read(key: _storageKey);
    if (rawJson == null || rawJson.isEmpty) {
      return [];
    }
    final List<dynamic> decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((e) => TodoModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveTodo(TodoModel todo) async {
    final todos = await getTodos();
    todos.removeWhere((e) => e.id == todo.id);
    todos.add(todo);
    await _persist(todos);
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    await saveTodo(todo);
  }

  @override
  Future<void> deleteTodo(String id) async {
    final todos = await getTodos();
    todos.removeWhere((e) => e.id == id);
    await _persist(todos);
  }

  Future<void> _persist(List<TodoModel> todos) async {
    final String jsonString = jsonEncode(todos.map((e) => e.toMap()).toList());
    await _storage.write(key: _storageKey, value: jsonString);
  }
}
