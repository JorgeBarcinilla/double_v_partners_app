import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/shared/widgets/button/custom_icon_button.dart';
import 'package:flutter/material.dart';

class UserLocationCardWidget extends StatelessWidget {
  final Function()? onDelete;
  const UserLocationCardWidget({super.key, required this.item, this.onDelete});

  final UserLocation item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: appBorderRadius,
        color: Theme.of(context).colorScheme.primary.withAlpha(20),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0),
            child: Icon(
              Icons.location_on,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${item.address}, ${item.city}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${item.state}, ${item.country} ${item.zipCode != null ? ', ${item.zipCode}' : ''}',
                  ),
                ],
              ),
            ),
          ),
          Visibility(
            visible: onDelete != null,
            child: CustomIconButton(
              icon: Icon(Icons.close),
              color: Colors.red,
              onPressed: onDelete,
            ),
          ),
        ],
      ),
    );
  }
}
