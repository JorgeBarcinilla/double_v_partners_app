import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:flutter/material.dart';

Future<void> showCustomBottomSheet(
  BuildContext context,
  Widget child, {
  EdgeInsetsGeometry? padding,
  bool isDismissible = true,
  bool enableDrag = true,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.vertical(top: appBorderRadius.topLeft),
    ),
    showDragHandle: enableDrag,
    useSafeArea: true,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    builder: (context) {
      return SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Container(
                    padding:
                        padding ??
                        const EdgeInsets.only(bottom: 10, left: 10, right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: appBorderRadius.topLeft,
                        topRight: appBorderRadius.topRight,
                      ),
                    ),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
