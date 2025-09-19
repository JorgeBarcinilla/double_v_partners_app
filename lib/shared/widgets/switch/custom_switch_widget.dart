import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'custom_switch_widget.freezed.dart';

@freezed
abstract class CustomSwitchConfig with _$CustomSwitchConfig {
  const factory CustomSwitchConfig({
    @Default('') String labelText,
    @Default(CustomSize.medium) CustomSize size,
    @Default(false) bool showBorder,
    @Default(false) bool value,
    @Default(false) bool disabled,
    FocusNode? focusNode,
    Border? border,
    BorderRadius? borderRadius,
    Color? backgroundColor,
    void Function(bool)? onChanged,
  }) = _CustomSwitchConfig;
}

class CustomSwitchWidget extends StatefulWidget {
  final CustomSwitchConfig config;
  const CustomSwitchWidget({super.key, required this.config});

  @override
  State<CustomSwitchWidget> createState() => CustomSwitchWidgetState();
}

class CustomSwitchWidgetState extends State<CustomSwitchWidget> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.config.value;
  }

  void _onChanged(bool value) {
    setState(() {
      _value = value;
    });
    widget.config.onChanged?.call(value);
  }

  void updateValue(bool value) {
    setState(() {
      _value = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color:
            widget.config.backgroundColor ??
            (theme.brightness == Brightness.dark
                ? Colors.grey.shade800
                : Colors.grey.shade200),
        borderRadius: widget.config.borderRadius ?? appBorderRadius,
        border: widget.config.showBorder
            ? widget.config.border ??
                  Border.all(
                    color: theme.brightness == Brightness.dark
                        ? Colors.grey.shade600
                        : Colors.grey.shade300,
                  )
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Tooltip(
                message: widget.config.labelText,
                child: Text(
                  widget.config.labelText,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: switch (widget.config.size) {
                      CustomSize.small => 12,
                      CustomSize.medium => 14,
                      CustomSize.large => 16,
                    },
                  ),
                ),
              ),
            ),
          ),
          Transform.scale(
            scale: switch (widget.config.size) {
              CustomSize.small => 0.6,
              CustomSize.medium => 0.8,
              CustomSize.large => 1,
            },
            child: Switch(
              focusNode: widget.config.focusNode,
              value: _value,
              onChanged: widget.config.disabled ? null : _onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
