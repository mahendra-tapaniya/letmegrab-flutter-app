import 'package:go_router/go_router.dart';
import '../presentation/pages/animation_task_page.dart';
import '../presentation/pages/dart_task_page.dart';
import '../presentation/pages/home_page.dart';
import '../presentation/pages/splash_page.dart';
import '../presentation/pages/todo_details_page.dart';
import '../presentation/pages/todo_list_page.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String animationTask = '/animation-task';
  static const String dartTask = '/dart-task';
  static const String todoList = '/todo-list';
  static const String todoDetails = '/todo-details/:id';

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
      GoRoute(
        path: todoList,
        name: 'todoList',
        builder: (context, state) => const TodoListPage(),
      ),
      GoRoute(
        path: todoDetails,
        name: 'todoDetails',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return TodoDetailsPage(todoId: id);
        },
      ),
    ],
  );
}
