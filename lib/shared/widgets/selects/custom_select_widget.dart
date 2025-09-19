import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/shared/widgets/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'custom_select_widget.freezed.dart';

enum CustomSelectSize { small, medium, large }

@freezed
abstract class CustomSelectConfig<T> with _$CustomSelectConfig<T> {
  const factory CustomSelectConfig({
    String? labelText,
    @Default([]) List<DropdownMenuItem<T>> items,
    @Default(CustomSelectSize.medium) CustomSelectSize size,
    @Default(false) bool hideBorder,
    @Default(true) bool floatingLabel,
    @Default(true) bool isDense,
    @Default(false) bool isExpanded,
    @Default(false) bool loading,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? hintText,
    String? errorText,
    TextEditingController? controller,
    FocusNode? focusNode,
    bool? autofocus,
    AutovalidateMode? autovalidateMode,
    TextInputType? keyboardType,
    Border? border,
    BorderRadius? borderRadius,
    Color? backgroundColor,
    ValueChanged<T?>? onChanged,
    T? value,
    List<Widget> Function(BuildContext)? selectedItemBuilder,
  }) = _CustomSelectConfig<T>;
}

class CustomSelectWidget<T> extends ConsumerWidget {
  final CustomSelectConfig<T> config;

  const CustomSelectWidget({super.key, required this.config});

  double _getFontSize(CustomSelectSize size) {
    switch (size) {
      case CustomSelectSize.small:
        return 12;
      case CustomSelectSize.medium:
        return 14;
      case CustomSelectSize.large:
        return 16;
    }
  }

  double _getHeight(CustomSelectSize size) {
    switch (size) {
      case CustomSelectSize.small:
        return 40;
      case CustomSelectSize.medium:
        return 46;
      case CustomSelectSize.large:
        return 52;
    }
  }

  double _getIconSize(CustomSelectSize size) {
    switch (size) {
      case CustomSelectSize.small:
        return 18;
      case CustomSelectSize.medium:
        return 22;
      case CustomSelectSize.large:
        return 26;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final fontSize = _getFontSize(config.size);
    final height = _getHeight(config.size);
    final iconSize = _getIconSize(config.size);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: config.floatingLabel ? null : height,
          decoration: BoxDecoration(
            color:
                config.backgroundColor ??
                (theme.brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade200),
            borderRadius: config.borderRadius ?? appBorderRadius,
            border: config.hideBorder && config.errorText == null
                ? null
                : config.errorText != null
                ? Border.all(color: Colors.red)
                : config.border ??
                      Border.all(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade600
                            : Colors.grey.shade300,
                      ),
          ),
          child: Row(
            children: [
              if (config.prefixIcon != null)
                Transform.scale(
                  scale: switch (config.size) {
                    CustomSelectSize.small => 0.8,
                    CustomSelectSize.medium => 1,
                    CustomSelectSize.large => 1.2,
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: config.prefixIcon,
                  ),
                ),
              Expanded(
                child: DropdownButtonFormField<T>(
                  isDense: config.isDense,
                  isExpanded: config.isExpanded,
                  value: config.value,
                  selectedItemBuilder: config.selectedItemBuilder,
                  dropdownColor:
                      Theme.of(context).brightness == Brightness.light
                      ? null
                      : Theme.of(context).appBarTheme.backgroundColor,
                  items: config.items
                      .map(
                        (item) => DropdownMenuItem<T>(
                          value: item.value,
                          child: DefaultTextStyle.merge(
                            style: TextStyle(fontSize: fontSize),
                            child: item.child,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: config.onChanged,
                  autovalidateMode: config.autovalidateMode,
                  autofocus: config.autofocus ?? false,
                  focusNode: config.focusNode,
                  iconEnabledColor: Theme.of(context).colorScheme.primary,
                  icon: config.loading
                      ? const SizedBox.shrink()
                      : Icon(Icons.arrow_drop_down, size: iconSize),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w400,
                  ),
                  borderRadius: config.borderRadius ?? appBorderRadius,
                  hint: Transform.translate(
                    offset: Offset(
                      0,
                      config.floatingLabel
                          ? 0
                          : switch (config.size) {
                              CustomSelectSize.large => -4,
                              CustomSelectSize.medium => -2,
                              CustomSelectSize.small => -1,
                            },
                    ), // mueve hacia arriba
                    child: Text(
                      config.hintText ?? config.labelText ?? '',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey.withOpacity(0.7),
                        fontSize: fontSize * (config.floatingLabel ? 1 : 1.1),
                      ),
                    ),
                  ),
                  decoration: InputDecoration(
                    border: UnderlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: appBorderRadius,
                    ),
                    disabledBorder: InputBorder.none,
                    contentPadding: switch (config.size) {
                      CustomSelectSize.small =>
                        config.floatingLabel
                            ? const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              )
                            : const EdgeInsets.only(
                                right: 8,
                                left: 8,
                                bottom: 8,
                              ),
                      CustomSelectSize.medium =>
                        config.floatingLabel
                            ? const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              )
                            : const EdgeInsets.only(
                                right: 10,
                                left: 10,
                                bottom: 5,
                              ),
                      CustomSelectSize.large =>
                        config.floatingLabel
                            ? const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              )
                            : const EdgeInsets.symmetric(horizontal: 12),
                    },
                    labelText: config.floatingLabel ? config.labelText : null,
                    labelStyle: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(
                          color: config.errorText != null
                              ? Colors.red
                              : Colors.grey.withOpacity(0.7),
                          fontSize: fontSize * (config.floatingLabel ? 1 : 1.1),
                        ),
                    floatingLabelStyle: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(
                          fontSize: fontSize,
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              if (config.suffixIcon != null || config.loading)
                Transform.scale(
                  scale: switch (config.size) {
                    CustomSelectSize.small => 0.8,
                    CustomSelectSize.medium => 1,
                    CustomSelectSize.large => 1.2,
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    child: config.loading
                        ? const LoadingWidget(size: 26, strokeWidth: 3)
                        : config.suffixIcon,
                  ),
                ),
            ],
          ),
        ),
        Visibility(
          visible: config.errorText?.isNotEmpty == true,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: switch (config.size) {
                CustomSelectSize.small => 8,
                CustomSelectSize.medium => 10,
                CustomSelectSize.large => 12,
              },
            ),
            child: Tooltip(
              message: '${config.errorText}',
              showDuration: const Duration(seconds: 5),
              child: Text(
                '${config.errorText}',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Colors.red),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
