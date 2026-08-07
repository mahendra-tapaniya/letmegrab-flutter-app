import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../core/constants/app_strings.dart';
import '../../core/services/notification_service.dart';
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
  final NotificationService _notificationService;

  TodoProvider(
    this._getTodoDataUseCase,
    this._saveTodoDataUseCase,
    this._updateUserTodoUseCase,
    this._deleteTodoDataUseCase,
    this._notificationService,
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
      _todoDataEntityList.add(
        todoDataEntity,
      ); // Now works without generic cast error!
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
      final todoDataEntity = _todoDataEntityList[index];
      if (todoDataEntity.status == TodoStatusEnum.done) return;

      _todoDataEntityList[index] = todoDataEntity.copyWith(
        isTodoRunning: true,
        status: TodoStatusEnum.inProgress,
      );
      _updateUserTodoUseCase.execute(_todoDataEntityList[index]);
      _notificationService.showNotification(
        id: todoDataEntity.id.hashCode,
        title: AppStrings.notificationTitleStarted,
        body: '${todoDataEntity.title} ${AppStrings.notificationBodyStarted}',
      );

      notifyListeners();
    }
  }

  void pauseTimer(String id) {
    final index = _todoDataEntityList.indexWhere((t) => t.id == id);
    if (index >= 0) {
      final todoDataEntity = _todoDataEntityList[index];

      _todoDataEntityList[index] = todoDataEntity.copyWith(
        isTodoRunning: false,
        status: TodoStatusEnum.inProgress,
      );
      _updateUserTodoUseCase.execute(_todoDataEntityList[index]);
      _notificationService.showNotification(
        id: todoDataEntity.id.hashCode,
        title: AppStrings.notificationTitlePaused,
        body: '${todoDataEntity.title} ${AppStrings.notificationBodyPaused}',
      );

      notifyListeners();
    }
  }

  void stopTimer(String id) {
    final index = _todoDataEntityList.indexWhere((t) => t.id == id);
    if (index >= 0) {
      final todoDataEntity = _todoDataEntityList[index];
      _todoDataEntityList[index] = todoDataEntity.copyWith(
        isTodoRunning: false,
        elapsedSec: todoDataEntity.targetDurationSec,
        status: TodoStatusEnum.done,
      );
      _updateUserTodoUseCase.execute(_todoDataEntityList[index]);
      _notificationService.showNotification(
        id: todoDataEntity.id.hashCode,
        title: AppStrings.notificationTitleCompleted,
        body: '${todoDataEntity.title} ${AppStrings.notificationBodyCompleted}',
      );

      notifyListeners();
    }
  }

  void _startGlobalTicker() {
    _tickerTimer?.cancel();
    _tickerTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      bool isChanges = false;
      for (int i = 0; i < _todoDataEntityList.length; i++) {
        final todoDataEntity = _todoDataEntityList[i];
        if (todoDataEntity.isTodoRunning) {
          final newElapsed = todoDataEntity.elapsedSec + 1;
          if (newElapsed >= todoDataEntity.targetDurationSec) {
            _todoDataEntityList[i] = todoDataEntity.copyWith(
              elapsedSec: todoDataEntity.targetDurationSec,
              isTodoRunning: false,
              status: TodoStatusEnum.done,
            );
            _notificationService.showNotification(
              id: todoDataEntity.id.hashCode,
              title: AppStrings.notificationTitleCompleted,
              body: '${todoDataEntity.title} ${AppStrings.notificationBodyCompleted}',
            );
          } else {
            _todoDataEntityList[i] = todoDataEntity.copyWith(elapsedSec: newElapsed);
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
