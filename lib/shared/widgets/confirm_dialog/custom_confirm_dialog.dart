import 'package:double_v_partners_app/shared/widgets/button/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConfirmDialogWidget extends ConsumerWidget {
  const ConfirmDialogWidget({
    super.key,
    required this.id,
    required this.title,
    required this.message,
    this.confirmText,
    this.cancelText,
    required this.close,
    required this.onConfirm,
    required this.onCancel,
    this.hiddenConfirmButton = false,
    this.hiddenCancelButton = false,
  });

  final String id;
  final String title;
  final String message;
  final String? confirmText;
  final String? cancelText;
  final bool hiddenConfirmButton;
  final bool hiddenCancelButton;
  final Function() onConfirm;
  final Function() onCancel;
  final Function({required String id}) close;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () {
                  close(id: id);
                },
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.grey.shade700
                    : Colors.grey.shade300,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 16,
              bottom: 8,
              left: 8,
              right: 8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Visibility(
                  visible: !hiddenCancelButton,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    child: CustomButtonWidget(
                      size: CustomButtonSize.small,
                      backgroundColor: Colors.red,
                      onTap: () {
                        close(id: id);
                        onCancel.call();
                      },
                      label: cancelText ?? 'Cancelar',
                    ),
                  ),
                ),
                Visibility(
                  visible: !hiddenConfirmButton,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    child: CustomButtonWidget(
                      size: CustomButtonSize.small,
                      backgroundColor: Colors.green,
                      onTap: () {
                        close(id: id);
                        onConfirm.call();
                      },
                      label: confirmText ?? 'Confirmar',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
