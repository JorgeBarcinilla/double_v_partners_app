import 'package:double_v_partners_app/features/home/home_screen.dart';
import 'package:double_v_partners_app/features/user/presentation/screens/create_user_screen.dart';
import 'package:double_v_partners_app/features/user/presentation/screens/list_users_screen.dart';
import 'package:double_v_partners_app/shared/widgets/theme/switch_theme_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationBarItem {
  const BottomNavigationBarItem({
    required this.icon,
    required this.label,
    required this.route,
    required this.title,
  });

  final Icon icon;
  final String label;
  final String title;
  final String route;
}

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;
  final List<BottomNavigationBarItem> bottomNavItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Inicio',
      route: ListUsersScreen.routeName,
      title: 'Usuarios',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person_add),
      label: 'Crear Usuario',
      route: CreateUserScreen.routeName,
      title: 'Crear Usuario',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(
      context,
    ).matchedLocation.replaceAll('/', '');
    final index = bottomNavItems.indexOf(
      bottomNavItems.firstWhere(
        (element) => element.route == currentPath,
        orElse: () => bottomNavItems[0],
      ),
    );
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            context.go('/${HomeScreen.routeName}');
          },
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(bottomNavItems[index].title)],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: SwitchThemeWidget(),
          ),
        ],
      ),
      body: SafeArea(child: child),

      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) {
          if (i != index) {
            context.go('/${bottomNavItems[i].route}');
          }
        },
        destinations: bottomNavItems
            .map((e) => NavigationDestination(icon: e.icon, label: e.label))
            .toList(),
      ),
    );
  }
}
