import 'package:get_it/get_it.dart';
import '../../presentation/state/splash_provider.dart';

final GetIt getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerFactory<SplashProvider>(() => SplashProvider());
}