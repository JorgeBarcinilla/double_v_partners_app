import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomIconButton extends ConsumerWidget {
  final Widget icon;
  final String? tooltip;
  final Color? color;
  final Color? backgroundColor;
  final Color? borderColor;
  final Function()? onPressed;
  final bool? disabled;

  const CustomIconButton({
    super.key,
    required this.icon,
    this.tooltip,
    this.onPressed,
    this.backgroundColor,
    this.borderColor,
    this.disabled,
    this.color,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return IconButton(
      icon: icon,
      tooltip: tooltip,
      disabledColor: theme.brightness == Brightness.dark
          ? backgroundColor != null
                ? Colors.grey.shade900
                : Colors.grey.withOpacity(0.5)
          : backgroundColor != null
          ? Colors.grey.shade100
          : Colors.grey.withOpacity(0.5),
      color: color ?? Theme.of(context).colorScheme.primary,
      onPressed: disabled ?? false ? null : onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          disabled ?? false || onPressed == null
              ? backgroundColor == null
                    ? Colors.transparent
                    : Colors.grey.withOpacity(0.5)
              : backgroundColor,
        ),
        side: WidgetStateProperty.all(
          BorderSide(
            color: disabled ?? false || onPressed == null
                ? borderColor == null
                      ? Colors.transparent
                      : backgroundColor != null
                      ? Colors.transparent
                      : Colors.grey.withOpacity(0.5)
                : borderColor ?? Colors.transparent,
            width: 3,
          ),
        ),
      ),
    );
  }
}
