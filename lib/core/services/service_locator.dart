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
import 'notification_service.dart';

final GetIt getIt = GetIt.instance;

void setupServiceLocator() {
  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerLazySingleton<FlutterSecureStorage>(
      () => const FlutterSecureStorage(),
    );
  }

  if (!getIt.isRegistered<NotificationService>()) {
    final notificationService = NotificationService();
    notificationService.init();
    getIt.registerSingleton<NotificationService>(notificationService);
  }

  if (!getIt.isRegistered<TodoScreenLocalDataSource>()) {
    getIt.registerLazySingleton<TodoScreenLocalDataSource>(
      () => TodoLocalDataSourceImpl(storage: getIt<FlutterSecureStorage>()),
    );
  }

  if (!getIt.isRegistered<TodoRepository>()) {
    getIt.registerLazySingleton<TodoRepository>(
      () => TodoRepositoryImpl(getIt<TodoScreenLocalDataSource>()),
    );
  }

  if (!getIt.isRegistered<DartNumbersUseCase>()) {
    getIt.registerLazySingleton(() => DartNumbersUseCase());
  }
  if (!getIt.isRegistered<GetTodoDataUseCase>()) {
    getIt.registerLazySingleton(
      () => GetTodoDataUseCase(getIt<TodoRepository>()),
    );
  }
  if (!getIt.isRegistered<SaveTodoDataUseCase>()) {
    getIt.registerLazySingleton(
      () => SaveTodoDataUseCase(getIt<TodoRepository>()),
    );
  }
  if (!getIt.isRegistered<UpdateUserTodoUseCase>()) {
    getIt.registerLazySingleton(
      () => UpdateUserTodoUseCase(getIt<TodoRepository>()),
    );
  }
  if (!getIt.isRegistered<DeleteTodoDataUseCase>()) {
    getIt.registerLazySingleton(
      () => DeleteTodoDataUseCase(getIt<TodoRepository>()),
    );
  }

  if (!getIt.isRegistered<SplashProvider>()) {
    getIt.registerFactory(() => SplashProvider());
  }
  if (!getIt.isRegistered<DartTaskProvider>()) {
    getIt.registerFactory(() => DartTaskProvider(getIt<DartNumbersUseCase>()));
  }

  if (!getIt.isRegistered<TodoProvider>()) {
    getIt.registerLazySingleton(
      () => TodoProvider(
        getIt<GetTodoDataUseCase>(),
        getIt<SaveTodoDataUseCase>(),
        getIt<UpdateUserTodoUseCase>(),
        getIt<DeleteTodoDataUseCase>(),
        getIt<NotificationService>(),
      ),
    );
  }
}
