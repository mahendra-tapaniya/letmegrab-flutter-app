import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../domain/entities/todo_data_entity.dart';
import '../../domain/usecases/delete_todo_usecase.dart';
import '../../domain/usecases/get_todos_usecase.dart';
import '../../domain/usecases/save_todo_usecase.dart';
import '../../domain/usecases/update_todo_usecase.dart';

class TodoProvider extends ChangeNotifier {
  final GetTodoDataUseCase _getTodoDataUseCase;
  final SaveTodoDataUseCase _saveTodoDataUseCase;
  final UpdateUserTodoUseCase _updateUserTodoUseCase;
  final DeleteTodoDataUseCase _deleteTodoDataUseCase;

  TodoProvider(
    this._getTodoDataUseCase,
    this._saveTodoDataUseCase,
    this._updateUserTodoUseCase,
    this._deleteTodoDataUseCase,
  ) {
    _startGlobalTicker();
  }

  List<TodoDataEntity> _todoDataEntityList = [];

  List<TodoDataEntity> get todoDataEntityList => _filterTodo();

  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  Timer? _tickerTimer;

  Future<void> loadTodo() async {
    final fetched = await _getTodoDataUseCase.execute();
    _todoDataEntityList = List<TodoDataEntity>.from(fetched);
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<TodoDataEntity> _filterTodo() {
    if (_searchQuery.trim().isEmpty) return _todoDataEntityList;
    return _todoDataEntityList
        .where(
          (t) =>
              t.title.toLowerCase().contains(_searchQuery.toLowerCase().trim()),
        )
        .toList();
  }

  TodoDataEntity? getTodoById(String id) {
    try {
      return _todoDataEntityList.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> addOrUpdateTodo(TodoDataEntity todoDataEntity) async {
    final existingIndex = _todoDataEntityList.indexWhere(
      (t) => t.id == todoDataEntity.id,
    );
    if (existingIndex >= 0) {
      _todoDataEntityList[existingIndex] = todoDataEntity;
      await _updateUserTodoUseCase.execute(todoDataEntity);
    } else {
      _todoDataEntityList.add(todoDataEntity); // Now works without generic cast error!
      await _saveTodoDataUseCase.execute(todoDataEntity);
    }
    notifyListeners();
  }

  Future<void> deleteTodo(String id) async {
    _todoDataEntityList.removeWhere((t) => t.id == id);
    await _deleteTodoDataUseCase.execute(id);
    notifyListeners();
  }

  // Timer Control Methods
  void startTimer(String id) {
    final index = _todoDataEntityList.indexWhere((t) => t.id == id);
    if (index >= 0) {
      final item = _todoDataEntityList[index];
      if (item.status == TodoStatusEnum.done) return;

      _todoDataEntityList[index] = item.copyWith(
        isTodoRunning: true,
        status: TodoStatusEnum.inProgress,
      );
      _updateUserTodoUseCase.execute(_todoDataEntityList[index]);
      notifyListeners();
    }
  }

  void pauseTimer(String id) {
    final index = _todoDataEntityList.indexWhere((t) => t.id == id);
    if (index >= 0) {
      _todoDataEntityList[index] = _todoDataEntityList[index].copyWith(
        isTodoRunning: false,
        status: TodoStatusEnum.inProgress,
      );
      _updateUserTodoUseCase.execute(_todoDataEntityList[index]);
      notifyListeners();
    }
  }

  void stopTimer(String id) {
    final index = _todoDataEntityList.indexWhere((t) => t.id == id);
    if (index >= 0) {
      final item = _todoDataEntityList[index];
      _todoDataEntityList[index] = item.copyWith(
        isTodoRunning: false,
        elapsedSec: item.targetDurationSec,
        status: TodoStatusEnum.done,
      );
      _updateUserTodoUseCase.execute(_todoDataEntityList[index]);
      notifyListeners();
    }
  }

  void _startGlobalTicker() {
    _tickerTimer?.cancel();
    _tickerTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      bool isChanges = false;
      for (int i = 0; i < _todoDataEntityList.length; i++) {
        final todo = _todoDataEntityList[i];
        if (todo.isTodoRunning) {
          final newElapsed = todo.elapsedSec + 1;
          if (newElapsed >= todo.targetDurationSec) {
            _todoDataEntityList[i] = todo.copyWith(
              elapsedSec: todo.targetDurationSec,
              isTodoRunning: false,
              status: TodoStatusEnum.done,
            );
          } else {
            _todoDataEntityList[i] = todo.copyWith(elapsedSec: newElapsed);
          }
          _updateUserTodoUseCase.execute(_todoDataEntityList[i]);
          isChanges = true;
        }
      }
      if (isChanges) {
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
