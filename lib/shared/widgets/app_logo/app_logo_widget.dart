import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:flutter/material.dart';

class AppLogoWidget extends StatelessWidget {
  final double? size;
  const AppLogoWidget({super.key, this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: appBorderRadius,
        image: DecorationImage(
          image: AssetImage(
            Theme.of(context).brightness == Brightness.dark
                ? 'assets/logo/app_icon_dark.png'
                : 'assets/logo/app_icon_light.png',
          ),
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}
