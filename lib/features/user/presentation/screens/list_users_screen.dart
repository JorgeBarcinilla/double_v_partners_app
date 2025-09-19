import 'package:double_v_partners_app/features/user/presentation/controllers/user_controller.dart';
import 'package:double_v_partners_app/features/user/presentation/widgets/user_card_widget.dart';
import 'package:double_v_partners_app/shared/widgets/empty/empty_widget.dart';
import 'package:double_v_partners_app/shared/widgets/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ListUsersScreen extends ConsumerWidget {
  static const String routeName = 'list_users';
  const ListUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final users = ref.watch(
      usersControllerProvider.select((state) => state.users),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      child: users.when(
        data: (users) {
          if (users.isEmpty) {
            return const Center(child: EmptyWidget(text: 'No hay usuarios'));
          }
          return ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return UserCardWidget(user: user);
            },
          );
        },
        loading: () => const Center(child: LoadingWidget()),
        error: (error, stack) => Center(
          child: EmptyWidget(
            text: 'Error al cargar usuarios',
            icon: Icons.warning,
          ),
        ),
      ),
    );
  }
}
