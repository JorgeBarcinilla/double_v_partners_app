import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final Widget? action;
  final CustomSize size;
  final bool showIcon;
  const EmptyWidget({
    super.key,
    this.text,
    this.icon,
    this.action,
    this.showIcon = true,
    this.size = CustomSize.medium,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Visibility(
                          visible: showIcon,
                          child: Icon(
                            icon ?? Icons.info,
                            size: switch (size) {
                              CustomSize.small => 20,
                              CustomSize.medium => 40,
                              CustomSize.large => 60,
                            },
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          text ?? 'No hay datos',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                color: Colors.grey,
                                fontSize: switch (size) {
                                  CustomSize.small => 12,
                                  CustomSize.medium => 14,
                                  CustomSize.large => 16,
                                },
                              ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: action != null,
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          action ?? const SizedBox(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
