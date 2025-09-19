// router.dart
import 'package:double_v_partners_app/features/home/home_screen.dart';
import 'package:double_v_partners_app/features/shell/app_shell.dart';
import 'package:double_v_partners_app/features/user/presentation/screens/create_user_screen.dart';
import 'package:double_v_partners_app/features/user/presentation/screens/list_users_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/${HomeScreen.routeName}',
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: '/${HomeScreen.routeName}',
        builder: (_, __) => const HomeScreen(),
      ),
      ShellRoute(
        builder: (_, __, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/${ListUsersScreen.routeName}',
            builder: (_, __) => const ListUsersScreen(),
          ),
          GoRoute(
            path: '/${CreateUserScreen.routeName}',
            builder: (_, __) => const CreateUserScreen(),
          ),
        ],
      ),
    ],
  );
}
