import 'package:double_v_partners_app/main.dart';
import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? showCustomSnackBar({
  required String label,
  Color? backgroundColor,
  Duration? duration,
  SnackBarAction? action,
  DismissDirection? dismissDirection,
  SnackBarBehavior behavior = SnackBarBehavior.floating,
}) {
  scaffoldMessengerKey.currentState?.hideCurrentSnackBar();
  return scaffoldMessengerKey.currentState?.showSnackBar(
    SnackBar(
      content: Text(label),
      backgroundColor: backgroundColor,
      behavior: behavior,
      dismissDirection: dismissDirection,
      duration:
          duration ??
          (action != null
              ? const Duration(days: 365)
              : const Duration(seconds: 3)),
      action: action,
    ),
  );
}
