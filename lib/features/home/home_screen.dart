import 'package:double_v_partners_app/features/user/presentation/screens/create_user_screen.dart';
import 'package:double_v_partners_app/features/user/presentation/screens/list_users_screen.dart';
import 'package:double_v_partners_app/shared/widgets/app_logo/app_logo_widget.dart';
import 'package:double_v_partners_app/shared/widgets/button/custom_button_widget.dart';
import 'package:double_v_partners_app/shared/widgets/theme/switch_theme_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(child: Center(child: const AppLogoWidget())),
                  SizedBox(
                    height: 200,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            CustomButtonWidget(
                              label: 'Ver Usuarios',
                              onTap: () =>
                                  context.go('/${ListUsersScreen.routeName}'),
                            ),
                            CustomButtonWidget(
                              label: 'Crear Usuario',
                              onTap: () =>
                                  context.go('/${CreateUserScreen.routeName}'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Center(
                    child: Text(
                      'Made with ❤️ by Jorge Palacio Barcinilla',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ),
                ],
              ),
              Positioned(top: 0, right: 16, child: SwitchThemeWidget()),
            ],
          ),
        ),
      ),
    );
  }
}
