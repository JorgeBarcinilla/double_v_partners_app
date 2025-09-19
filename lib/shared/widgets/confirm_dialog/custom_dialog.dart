import 'package:double_v_partners_app/config/router/app_router.dart';
import 'package:double_v_partners_app/shared/widgets/confirm_dialog/custom_confirm_dialog.dart';
import 'package:flutter/material.dart';

class CustomDialog {
  static final dialogIds = <String>{};

  static Future<T?> show<T>({
    required String id,
    required Widget content,
    bool barrierDismissible = true,
  }) async {
    if (dialogIds.contains(id)) {
      return null; // Asegura que no se muestre el dialogo dos veces
    }
    dialogIds.add(id);
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) return null; // Asegura que el contexto no sea nulo
    return showDialog<T>(
      barrierDismissible: barrierDismissible,
      context: context,
      builder: (context) {
        return Dialog(
          child: SizedBox(width: double.infinity, child: content),
        );
      },
    ).whenComplete(() {
      dialogIds.remove(id);
    });
  }

  static Future<bool> showConfirmDialog({
    required String id,
    required String title,
    required String message,
    String? confirmText,
    String? cancelText,
    bool hiiddenConfirmButton = false,
    bool hiiddenCancelButton = false,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) async {
    bool value = false;
    return show(
      id: id,
      content: ConfirmDialogWidget(
        id: id,
        title: title,
        message: message,
        confirmText: confirmText,
        cancelText: cancelText,
        hiddenConfirmButton: hiiddenConfirmButton,
        hiddenCancelButton: hiiddenCancelButton,
        onConfirm: () {
          value = true;
          onConfirm?.call();
        },
        onCancel: () {
          value = false;
          onCancel?.call();
        },
        close: close,
      ),
    ).then((_) => value);
  }

  static void close({required String id}) {
    if (dialogIds.contains(id)) {
      dialogIds.remove(id);
      if (navigatorKey.currentState?.canPop() ?? false) {
        navigatorKey.currentState?.pop();
      }
    }
  }
}
