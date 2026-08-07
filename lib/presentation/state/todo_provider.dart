import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/usecases/delete_todo_usecase.dart';
import '../../domain/usecases/get_todos_usecase.dart';
import '../../domain/usecases/save_todo_usecase.dart';
import '../../domain/usecases/update_todo_usecase.dart';

class TodoProvider extends ChangeNotifier {
  final GetTodosUseCase _getTodosUseCase;
  final SaveTodoUseCase _saveTodoUseCase;
  final UpdateTodoUseCase _updateTodoUseCase;
  final DeleteTodoUseCase _deleteTodoUseCase;

  TodoProvider(
    this._getTodosUseCase,
    this._saveTodoUseCase,
    this._updateTodoUseCase,
    this._deleteTodoUseCase,
  ) {
    _startGlobalTicker();
  }

  List<TodoEntity> _todos = [];

  List<TodoEntity> get todos => _filteredTodos();

  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  Timer? _tickerTimer;

  Future<void> loadTodos() async {
    final fetched = await _getTodosUseCase.execute();
    _todos = List<TodoEntity>.from(fetched); // Enforce List<TodoEntity> type
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<TodoEntity> _filteredTodos() {
    if (_searchQuery.trim().isEmpty) return _todos;
    return _todos
        .where(
          (t) =>
              t.title.toLowerCase().contains(_searchQuery.toLowerCase().trim()),
        )
        .toList();
  }

  TodoEntity? getTodoById(String id) {
    try {
      return _todos.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> addOrUpdateTodo(TodoEntity todo) async {
    final existingIndex = _todos.indexWhere((t) => t.id == todo.id);
    if (existingIndex >= 0) {
      _todos[existingIndex] = todo;
      await _updateTodoUseCase.execute(todo);
    } else {
      _todos.add(todo); // Now works without generic cast error!
      await _saveTodoUseCase.execute(todo);
    }
    notifyListeners();
  }

  Future<void> deleteTodo(String id) async {
    _todos.removeWhere((t) => t.id == id);
    await _deleteTodoUseCase.execute(id);
    notifyListeners();
  }

  // Timer Control Methods
  void startTimer(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index >= 0) {
      final item = _todos[index];
      if (item.status == TodoStatus.done) return;

      _todos[index] = item.copyWith(
        isRunning: true,
        status: TodoStatus.inProgress,
      );
      _updateTodoUseCase.execute(_todos[index]);
      notifyListeners();
    }
  }

  void pauseTimer(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index >= 0) {
      _todos[index] = _todos[index].copyWith(
        isRunning: false,
        status: TodoStatus.inProgress,
      );
      _updateTodoUseCase.execute(_todos[index]);
      notifyListeners();
    }
  }

  void stopTimer(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index >= 0) {
      final item = _todos[index];
      _todos[index] = item.copyWith(
        isRunning: false,
        elapsedSeconds: item.targetDurationSeconds,
        status: TodoStatus.done,
      );
      _updateTodoUseCase.execute(_todos[index]);
      notifyListeners();
    }
  }

  void _startGlobalTicker() {
    _tickerTimer?.cancel();
    _tickerTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      bool hasChanges = false;
      for (int i = 0; i < _todos.length; i++) {
        final todo = _todos[i];
        if (todo.isRunning) {
          final newElapsed = todo.elapsedSeconds + 1;
          if (newElapsed >= todo.targetDurationSeconds) {
            _todos[i] = todo.copyWith(
              elapsedSeconds: todo.targetDurationSeconds,
              isRunning: false,
              status: TodoStatus.done,
            );
          } else {
            _todos[i] = todo.copyWith(elapsedSeconds: newElapsed);
          }
          _updateTodoUseCase.execute(_todos[i]);
          hasChanges = true;
        }
      }
      if (hasChanges) {
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _tickerTimer?.cancel();
    super.dispose();
  }
}
