import 'package:go_router/go_router.dart';

import '../core/constants/app_routes.dart';
import '../presentation/pages/animation_task_screen.dart';
import '../presentation/pages/dart_task_screen.dart';
import '../presentation/pages/dashboard_screen.dart';
import '../presentation/pages/splash_page.dart';
import '../presentation/pages/todo_details_page.dart';
import '../presentation/pages/todo_list_page.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: AppRoutes.splashName,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.homeName,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.animationTask,
        name: AppRoutes.animationTaskName,
        builder: (context, state) => const AnimationTaskScreen(),
      ),
      GoRoute(
        path: AppRoutes.dartTask,
        name: AppRoutes.dartTaskName,
        builder: (context, state) => const DartTaskScreen(),
      ),
      GoRoute(
        path: AppRoutes.todoList,
        name: AppRoutes.todoListName,
        builder: (context, state) => const TodoListPage(),
      ),
      GoRoute(
        path: AppRoutes.todoDetails,
        name: AppRoutes.todoDetailsName,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return TodoDetailsPage(todoId: id);
        },
      ),
    ],
  );
}
