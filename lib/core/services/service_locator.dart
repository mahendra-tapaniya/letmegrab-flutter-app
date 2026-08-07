import 'package:get_it/get_it.dart';
import '../../domain/usecases/process_numbers_usecase.dart';
import '../../presentation/state/dart_task_provider.dart';
import '../../presentation/state/splash_provider.dart';

final GetIt getIt = GetIt.instance;

void setupServiceLocator() {
  if (!getIt.isRegistered<ProcessNumbersUseCase>()) {
    getIt.registerLazySingleton<ProcessNumbersUseCase>(
      () => ProcessNumbersUseCase(),
    );
  }
  if (!getIt.isRegistered<SplashProvider>()) {
    getIt.registerFactory<SplashProvider>(() => SplashProvider());
  }
  if (!getIt.isRegistered<DartTaskProvider>()) {
    getIt.registerFactory<DartTaskProvider>(
      () => DartTaskProvider(getIt<ProcessNumbersUseCase>()),
    );
  }
}
