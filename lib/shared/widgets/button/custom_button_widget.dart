import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/shared/widgets/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum CustomButtonType { basic, alternate }

enum CustomButtonSize { small, medium, large }

class CustomButtonWidget extends ConsumerWidget {
  final void Function()? onTap;
  final String label;
  final bool loading;
  final IconData? preffixIcon;
  final IconData? suffixIcon;
  final Widget? preffixWidget;
  final Widget? suffixWidget;
  final Axis direction;
  final bool expanded;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final Color? textColor;
  final CustomButtonType type;
  final CustomButtonSize size;
  final double elevation;
  const CustomButtonWidget({
    super.key,
    this.onTap,
    required this.label,
    this.preffixIcon,
    this.suffixIcon,
    this.loading = false,
    this.expanded = false,
    this.backgroundColor,
    this.elevation = 0,
    this.textStyle,
    this.textColor,
    this.preffixWidget,
    this.suffixWidget,
    this.type = CustomButtonType.basic,
    this.size = CustomButtonSize.medium,
    this.direction = Axis.vertical,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return expanded
        ? Expanded(child: _buildButton(context, theme))
        : _buildButton(context, theme);
  }

  Widget _buildButton(BuildContext context, ThemeData theme) {
    return Material(
      elevation: elevation,
      shape: RoundedRectangleBorder(borderRadius: appSmallBorderRadius),
      color: onTap == null
          ? switch (type) {
              CustomButtonType.basic =>
                theme.brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade300,
              CustomButtonType.alternate => Colors.grey.withOpacity(0.1),
            }
          : switch (type) {
              CustomButtonType.basic =>
                backgroundColor ?? Theme.of(context).colorScheme.primary,
              CustomButtonType.alternate =>
                backgroundColor?.withOpacity(0.2) ??
                    Theme.of(context).colorScheme.primary.withOpacity(0.2),
            },
      child: InkWell(
        onTap: loading ? null : onTap,
        borderRadius: appSmallBorderRadius,
        child: Container(
          padding: switch (size) {
            CustomButtonSize.small => EdgeInsets.only(
              right: 15,
              left: 15,
              top: 2,
              bottom: 2,
            ),
            CustomButtonSize.medium => EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 6,
            ),
            CustomButtonSize.large => EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 10,
            ),
          },
          decoration: BoxDecoration(borderRadius: appSmallBorderRadius),
          child: loading
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LoadingWidget(
                      size: switch (size) {
                        CustomButtonSize.small => 20,
                        CustomButtonSize.medium => 24,
                        CustomButtonSize.large => 28,
                      },
                      color:
                          textColor ??
                          switch (type) {
                            CustomButtonType.basic => Theme.of(
                              context,
                            ).scaffoldBackgroundColor,
                            CustomButtonType.alternate =>
                              backgroundColor ??
                                  Theme.of(context).colorScheme.primary,
                          },
                    ),
                  ],
                )
              : direction == Axis.vertical
              ? Column(
                  mainAxisAlignment:
                      preffixIcon != null ||
                          suffixIcon != null ||
                          preffixWidget != null ||
                          suffixWidget != null
                      ? MainAxisAlignment.spaceBetween
                      : MainAxisAlignment.center,
                  children: [
                    Visibility(
                      visible: preffixIcon != null || preffixWidget != null,
                      child:
                          preffixWidget ??
                          Icon(
                            preffixIcon,
                            color: onTap == null
                                ? Colors.grey
                                : textColor ??
                                      switch (type) {
                                        CustomButtonType.basic => Theme.of(
                                          context,
                                        ).scaffoldBackgroundColor,
                                        CustomButtonType.alternate =>
                                          backgroundColor ??
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      },
                          ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style:
                          textStyle?.copyWith(
                            color:
                                textColor ??
                                switch (type) {
                                  CustomButtonType.basic => Theme.of(
                                    context,
                                  ).scaffoldBackgroundColor,
                                  CustomButtonType.alternate =>
                                    backgroundColor ??
                                        Theme.of(context).colorScheme.primary,
                                },
                          ) ??
                          (switch (size) {
                            CustomButtonSize.large => Theme.of(
                              context,
                            ).textTheme.titleLarge,
                            CustomButtonSize.medium => Theme.of(
                              context,
                            ).textTheme.titleMedium,
                            CustomButtonSize.small => Theme.of(
                              context,
                            ).textTheme.titleSmall,
                          })?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: onTap == null
                                ? Colors.grey
                                : textColor ??
                                      switch (type) {
                                        CustomButtonType.basic => Theme.of(
                                          context,
                                        ).scaffoldBackgroundColor,
                                        CustomButtonType.alternate =>
                                          backgroundColor ??
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      },
                          ),
                    ),
                    SizedBox(height: 5),
                    Visibility(
                      visible: suffixIcon != null || suffixWidget != null,
                      child:
                          suffixWidget ??
                          Icon(
                            suffixIcon,
                            color: onTap == null
                                ? Colors.grey
                                : textColor ??
                                      switch (type) {
                                        CustomButtonType.basic => Theme.of(
                                          context,
                                        ).scaffoldBackgroundColor,
                                        CustomButtonType.alternate =>
                                          backgroundColor ??
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      },
                          ),
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment:
                      preffixIcon != null ||
                          suffixIcon != null ||
                          preffixWidget != null ||
                          suffixWidget != null
                      ? MainAxisAlignment.spaceBetween
                      : MainAxisAlignment.center,
                  children: [
                    Visibility(
                      visible: preffixIcon != null || preffixWidget != null,
                      child:
                          preffixWidget ??
                          Icon(
                            preffixIcon,
                            color: onTap == null
                                ? Colors.grey
                                : textColor ??
                                      switch (type) {
                                        CustomButtonType.basic => Theme.of(
                                          context,
                                        ).scaffoldBackgroundColor,
                                        CustomButtonType.alternate =>
                                          backgroundColor ??
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      },
                          ),
                    ),
                    SizedBox(width: 5),
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style:
                          textStyle?.copyWith(
                            color:
                                textColor ??
                                switch (type) {
                                  CustomButtonType.basic => Theme.of(
                                    context,
                                  ).scaffoldBackgroundColor,
                                  CustomButtonType.alternate =>
                                    backgroundColor ??
                                        Theme.of(context).colorScheme.primary,
                                },
                          ) ??
                          (switch (size) {
                            CustomButtonSize.large => Theme.of(
                              context,
                            ).textTheme.titleLarge,
                            CustomButtonSize.medium => Theme.of(
                              context,
                            ).textTheme.titleMedium,
                            CustomButtonSize.small => Theme.of(
                              context,
                            ).textTheme.titleSmall,
                          })?.copyWith(
                            fontWeight: FontWeight.normal,
                            color: onTap == null
                                ? Colors.grey
                                : textColor ??
                                      switch (type) {
                                        CustomButtonType.basic => Theme.of(
                                          context,
                                        ).scaffoldBackgroundColor,
                                        CustomButtonType.alternate =>
                                          backgroundColor ??
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      },
                          ),
                    ),
                    SizedBox(width: 5),
                    Visibility(
                      visible: suffixIcon != null || suffixWidget != null,
                      child:
                          suffixWidget ??
                          Icon(
                            suffixIcon,
                            color: onTap == null
                                ? Colors.grey
                                : textColor ??
                                      switch (type) {
                                        CustomButtonType.basic => Theme.of(
                                          context,
                                        ).scaffoldBackgroundColor,
                                        CustomButtonType.alternate =>
                                          backgroundColor ??
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      },
                          ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
