import 'package:go_router/go_router.dart';
import '../presentation/pages/animation_task_page.dart';
import '../presentation/pages/dart_task_page.dart';
import '../presentation/pages/home_page.dart';
import '../presentation/pages/splash_page.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String animationTask = '/animation-task';
  static const String dartTask = '/dart-task';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: animationTask,
        name: 'animationTask',
        builder: (context, state) => const AnimationTaskPage(),
      ),
      GoRoute(
        path: dartTask,
        name: 'dartTask',
        builder: (context, state) => const DartTaskPage(),
      ),
    ],
  );
}
