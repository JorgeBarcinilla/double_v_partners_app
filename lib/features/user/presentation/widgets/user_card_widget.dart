import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/features/user/presentation/controllers/user_controller.dart';
import 'package:double_v_partners_app/features/user/presentation/widgets/user_info_widget.dart';
import 'package:double_v_partners_app/shared/utils/string.dart';
import 'package:double_v_partners_app/shared/widgets/bottom_sheet/custom_bottom_sheet_widget.dart';
import 'package:double_v_partners_app/shared/widgets/button/custom_icon_button.dart';
import 'package:double_v_partners_app/shared/widgets/confirm_dialog/custom_dialog.dart';
import 'package:double_v_partners_app/shared/widgets/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserCardWidget extends ConsumerWidget {
  const UserCardWidget({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loadingsUsers = ref.watch(
      usersControllerProvider.select((state) => state.loadingIds),
    );
    return InkWell(
      borderRadius: appBorderRadius,
      onTap: () {
        showCustomBottomSheet(context, UserInfoWidget(user: user));
      },
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: appBorderRadius,
          border: Border.all(
            color: Theme.of(context).colorScheme.primary.withAlpha(60),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              child: Text(
                user.name.isNotEmpty
                    ? '${user.name[0]}${user.lastName[0]}'.toUpperCase()
                    : '?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${user.name} ${user.lastName}'.capitalize(),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${user.locations.length} '
                      '${user.locations.length == 1 ? 'ubicación' : 'ubicaciones'}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            switch (loadingsUsers.contains(user.id)) {
              true => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: const LoadingWidget(size: 20, color: Colors.red),
              ),
              false => CustomIconButton(
                icon: Icon(Icons.close, color: Colors.red),
                onPressed: () {
                  CustomDialog.showConfirmDialog(
                    id: '${user.id}',
                    title: 'Eliminar usuario',
                    message:
                        '¿Estás seguro de que deseas eliminar este usuario?',
                  ).then((confirmed) async {
                    if (confirmed) {
                      ref
                          .read(usersControllerProvider.notifier)
                          .deleteUser(user.id);
                    }
                  });
                },
              ),
            },
          ],
        ),
      ),
    );
  }
}
