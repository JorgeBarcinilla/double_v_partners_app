import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/features/user/presentation/widgets/user_location_card_widget.dart';
import 'package:flutter/material.dart';

class UserInfoWidget extends StatelessWidget {
  final User user;
  const UserInfoWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            child: Text(
              user.name.isNotEmpty
                  ? '${user.name[0]}${user.lastName[0]}'.toUpperCase()
                  : '?',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            '${user.name} ${user.lastName}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            user.email,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withAlpha(20),
              borderRadius: appBorderRadius,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Direcciones',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                Container(
                  height: 150,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListView.separated(
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemCount: user.locations.length,
                    itemBuilder: (context, index) {
                      final location = user.locations[index];
                      return UserLocationCardWidget(item: location);
                    },
                  ),
                ),
                Text(
                  '${user.locations.length} ${user.locations.length == 1 ? 'dirección' : 'direcciones'}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
