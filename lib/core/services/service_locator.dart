import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import '../../data/datasources/todo_local_datasource.dart';
import '../../data/repositories/todo_repository_impl.dart';
import '../../domain/repositories/todo_repository.dart';
import '../../domain/usecases/delete_todo_usecase.dart';
import '../../domain/usecases/get_todos_usecase.dart';
import '../../domain/usecases/process_numbers_usecase.dart';
import '../../domain/usecases/save_todo_usecase.dart';
import '../../domain/usecases/update_todo_usecase.dart';
import '../../presentation/state/dart_task_provider.dart';
import '../../presentation/state/splash_provider.dart';
import '../../presentation/state/todo_provider.dart';

final GetIt getIt = GetIt.instance;

void setupServiceLocator() {
  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerLazySingleton<FlutterSecureStorage>(
      () => const FlutterSecureStorage(),
    );
  }

  if (!getIt.isRegistered<TodoLocalDataSource>()) {
    getIt.registerLazySingleton<TodoLocalDataSource>(
      () => TodoLocalDataSourceImpl(storage: getIt<FlutterSecureStorage>()),
    );
  }

  if (!getIt.isRegistered<TodoRepository>()) {
    getIt.registerLazySingleton<TodoRepository>(
      () => TodoRepositoryImpl(getIt<TodoLocalDataSource>()),
    );
  }

  if (!getIt.isRegistered<ProcessNumbersUseCase>()) {
    getIt.registerLazySingleton(() => ProcessNumbersUseCase());
  }
  if (!getIt.isRegistered<GetTodosUseCase>()) {
    getIt.registerLazySingleton(() => GetTodosUseCase(getIt<TodoRepository>()));
  }
  if (!getIt.isRegistered<SaveTodoUseCase>()) {
    getIt.registerLazySingleton(() => SaveTodoUseCase(getIt<TodoRepository>()));
  }
  if (!getIt.isRegistered<UpdateTodoUseCase>()) {
    getIt.registerLazySingleton(
      () => UpdateTodoUseCase(getIt<TodoRepository>()),
    );
  }
  if (!getIt.isRegistered<DeleteTodoUseCase>()) {
    getIt.registerLazySingleton(
      () => DeleteTodoUseCase(getIt<TodoRepository>()),
    );
  }

  if (!getIt.isRegistered<SplashProvider>()) {
    getIt.registerFactory(() => SplashProvider());
  }
  if (!getIt.isRegistered<DartTaskProvider>()) {
    getIt.registerFactory(
      () => DartTaskProvider(getIt<ProcessNumbersUseCase>()),
    );
  }

  if (!getIt.isRegistered<TodoProvider>()) {
    getIt.registerLazySingleton(
      () => TodoProvider(
        getIt<GetTodosUseCase>(),
        getIt<SaveTodoUseCase>(),
        getIt<UpdateTodoUseCase>(),
        getIt<DeleteTodoUseCase>(),
      ),
    );
  }
}
