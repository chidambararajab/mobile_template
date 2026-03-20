import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_template/core/navigation/bottom_nav_scaffold.dart';
import 'package:mobile_template/features/add_todo/presentation/pages/add_todo_page.dart';
import 'package:mobile_template/features/profile/presentation/pages/profile_page.dart';
import 'package:mobile_template/features/todo/presentation/pages/todo_list_page.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/todos',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return BottomNavScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/todos',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: TodoListPage(),
            ),
          ),
          GoRoute(
            path: '/add-todo',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AddTodoPage(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfilePage(),
            ),
          ),
        ],
      ),
    ],
  );
}
