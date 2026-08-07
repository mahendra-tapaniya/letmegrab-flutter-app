import 'package:go_router/go_router.dart';

import '../presentation/pages/splash_page.dart';
abstract class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String animationTask = '/animation-task';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
    ],
  );
}