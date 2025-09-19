import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/shared/widgets/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'custom_input_widget.freezed.dart';

enum CustomInputSize { small, medium, large }

enum CustomInputFormat { number, text, email, none, int }

@freezed
abstract class CustomInputConfig with _$CustomInputConfig {
  const factory CustomInputConfig({
    String? labelText,
    @Default(false) bool hideBorder,
    @Default(true) bool floatingLabel,
    @Default(CustomInputSize.medium) CustomInputSize size,
    @Default(CustomInputFormat.none) CustomInputFormat format,
    @Default(false) bool readOnly,
    @Default(1) int maxLines,
    @Default(false) bool loading,
    @Default(TextAlign.left) TextAlign textAlign,
    @Default(FloatingLabelAlignment.start)
    FloatingLabelAlignment floatingLabelAlignment,
    @Default(true) bool enabled,
    @Default(1) int fractionDigits,
    @Default(false) bool enableDidUpdateWidget,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? hintText,
    TextInputAction? textInputAction,
    TextEditingController? controller,
    FocusNode? focusNode,
    ValueChanged<String>? onFieldSubmitted,
    void Function()? onTap,
    String? Function(String)? validateFixed,
    String? value,
    bool? autofocus,
    AutovalidateMode? autovalidateMode,
    TextInputType? keyboardType,
    Border? border,
    BorderRadius? borderRadius,
    Color? backgroundColor,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onBlur,
    int? minLines,
  }) = _CustomInputConfig;
}

class CustomInputWidget extends StatefulWidget {
  final CustomInputConfig config;

  const CustomInputWidget({super.key, required this.config});

  @override
  State<CustomInputWidget> createState() => _CustomInputWidgetState();
}

class _CustomInputWidgetState extends State<CustomInputWidget> {
  late final TextEditingController _internalController;
  late final FocusNode _internalFocusNode;
  late bool _isFocused;

  @override
  void initState() {
    super.initState();
    _internalController =
        widget.config.controller ??
        TextEditingController(text: widget.config.value);
    _internalFocusNode = widget.config.focusNode ?? FocusNode();
    _isFocused = _internalFocusNode.hasFocus;

    _internalFocusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() {
      _isFocused = _internalFocusNode.hasFocus;
    });

    if (!_internalFocusNode.hasFocus) {
      final value = _internalController.text;
      final fixValue = widget.config.validateFixed?.call(value) ?? '';
      if (widget.config.validateFixed != null && fixValue != value) {
        _internalController.value = TextEditingValue(
          text: fixValue,
          selection: TextSelection.collapsed(offset: fixValue.length),
        );
        widget.config.onBlur?.call(fixValue);
      } else {
        widget.config.onBlur?.call(value);
      }
    }
  }

  @override
  void dispose() {
    _internalFocusNode.removeListener(_handleFocusChange);
    if (widget.config.controller == null) _internalController.dispose();
    if (widget.config.focusNode == null) _internalFocusNode.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CustomInputWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.config.enableDidUpdateWidget &&
        widget.config.controller == null) {
      _internalController.text = widget.config.value ?? '';
    }
  }

  double _getFontSize(CustomInputSize size) {
    switch (size) {
      case CustomInputSize.small:
        return 14;
      case CustomInputSize.medium:
        return 16;
      case CustomInputSize.large:
        return 18;
    }
  }

  double _getHeight(CustomInputSize size) {
    switch (size) {
      case CustomInputSize.small:
        return 40;
      case CustomInputSize.medium:
        return 44;
      case CustomInputSize.large:
        return 48;
    }
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = _getFontSize(widget.config.size);
    final height = _getHeight(widget.config.size);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: widget.config.floatingLabel ? null : height,
          decoration: BoxDecoration(
            color:
                widget.config.backgroundColor ??
                (Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade200),
            borderRadius: widget.config.borderRadius ?? appBorderRadius,
            border: widget.config.hideBorder && widget.config.errorText == null
                ? null
                : _isFocused
                ? Border.all(color: Theme.of(context).colorScheme.primary)
                : widget.config.errorText != null
                ? Border.all(color: Colors.red)
                : widget.config.border ??
                      Border.all(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.grey.shade600
                            : Colors.grey.shade300,
                      ),
          ),
          child: Row(
            children: [
              if (widget.config.prefixIcon != null)
                Transform.scale(
                  scale: switch (widget.config.size) {
                    CustomInputSize.small => 0.8,
                    CustomInputSize.medium => 1,
                    CustomInputSize.large => 1.2,
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 8, right: 4),
                    child: widget.config.prefixIcon,
                  ),
                ),
              Expanded(
                child: TextFormField(
                  readOnly: widget.config.readOnly,
                  onTap: widget.config.onTap,
                  enabled: widget.config.enabled,
                  minLines: widget.config.minLines,
                  maxLines:
                      widget.config.maxLines + (widget.config.minLines ?? 0),
                  autovalidateMode: widget.config.autovalidateMode,
                  autofocus: widget.config.autofocus ?? false,
                  onFieldSubmitted: widget.config.onFieldSubmitted,
                  textAlign: widget.config.textAlign,
                  textInputAction: widget.config.textInputAction,
                  keyboardType: switch (widget.config.format) {
                    CustomInputFormat.int =>
                      const TextInputType.numberWithOptions(),
                    CustomInputFormat.number =>
                      const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: false,
                      ),
                    CustomInputFormat.text => TextInputType.text,
                    CustomInputFormat.email => TextInputType.emailAddress,
                    CustomInputFormat.none =>
                      widget.config.keyboardType ?? TextInputType.text,
                  },
                  controller: _internalController,
                  focusNode: _internalFocusNode,
                  inputFormatters: [
                    switch (widget.config.format) {
                      CustomInputFormat.number => DecimalTextInputFormatter(),
                      CustomInputFormat.int =>
                        FilteringTextInputFormatter.digitsOnly,
                      CustomInputFormat.text =>
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^[a-zA-Z\s]*$'),
                        ),
                      CustomInputFormat.email =>
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'),
                        ),
                      CustomInputFormat.none =>
                        FilteringTextInputFormatter.allow(RegExp(r'^.*$')),
                    }, // Permite solo números y un punto decimal
                  ],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: widget.config.enabled ? null : Colors.grey,
                    fontSize:
                        fontSize * (widget.config.floatingLabel ? 1 : 1.1),
                    fontWeight: FontWeight.w400,
                  ),
                  onChanged: widget.config.onChanged,
                  decoration: InputDecoration(
                    border: UnderlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: appBorderRadius,
                    ),
                    disabledBorder: InputBorder.none,
                    contentPadding: switch (widget.config.size) {
                      CustomInputSize.small =>
                        widget.config.floatingLabel
                            ? EdgeInsets.only(
                                right: widget.config.suffixIcon != null ? 0 : 8,
                                left: widget.config.prefixIcon != null ? 0 : 8,
                                top: 6,
                                bottom: 6,
                              )
                            : EdgeInsets.only(
                                right: widget.config.suffixIcon != null ? 0 : 8,
                                left: widget.config.prefixIcon != null ? 0 : 8,
                                bottom: 8,
                              ),
                      CustomInputSize.medium =>
                        widget.config.floatingLabel
                            ? EdgeInsets.only(
                                right: widget.config.suffixIcon != null
                                    ? 0
                                    : 10,
                                left: widget.config.prefixIcon != null ? 0 : 10,
                                top: 8,
                                bottom: 8,
                              )
                            : EdgeInsets.only(
                                right: widget.config.suffixIcon != null
                                    ? 0
                                    : 10,
                                left: widget.config.prefixIcon != null ? 0 : 10,
                                bottom: 5,
                              ),
                      CustomInputSize.large =>
                        widget.config.floatingLabel
                            ? EdgeInsets.only(
                                right: widget.config.suffixIcon != null
                                    ? 0
                                    : 12,
                                left: widget.config.prefixIcon != null ? 0 : 12,
                                top: 10,
                                bottom: 10,
                              )
                            : EdgeInsets.only(
                                right: widget.config.suffixIcon != null
                                    ? 0
                                    : 12,
                                left: widget.config.prefixIcon != null ? 0 : 12,
                              ),
                    },
                    hintText: widget.config.hintText ?? widget.config.labelText,
                    hintStyle: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(
                          color: Colors.grey.withOpacity(0.7),
                          fontSize:
                              fontSize *
                              (widget.config.floatingLabel ? 1 : 1.1),
                        ),
                    labelText: widget.config.floatingLabel
                        ? widget.config.labelText
                        : null,
                    labelStyle: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(
                          color: widget.config.enabled
                              ? widget.config.errorText != null && !_isFocused
                                    ? Colors.red.withOpacity(0.7)
                                    : null
                              : Colors.grey,
                          fontSize:
                              fontSize *
                              (widget.config.floatingLabel ? 1 : 1.1),
                        ),
                    floatingLabelAlignment:
                        widget.config.floatingLabelAlignment,
                    floatingLabelStyle: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(
                          fontSize: fontSize,
                          color: widget.config.enabled
                              ? widget.config.errorText != null && !_isFocused
                                    ? Colors.red
                                    : Theme.of(context).colorScheme.primary
                              : Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ),
              if (widget.config.suffixIcon != null || widget.config.loading)
                Transform.scale(
                  scale: switch (widget.config.size) {
                    CustomInputSize.small => 0.8,
                    CustomInputSize.medium => 1,
                    CustomInputSize.large => 1.2,
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8, left: 4),
                    child: widget.config.loading
                        ? const LoadingWidget(size: 26, strokeWidth: 3)
                        : widget.config.suffixIcon,
                  ),
                ),
            ],
          ),
        ),
        Visibility(
          visible: widget.config.errorText?.isNotEmpty == true,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: switch (widget.config.size) {
                CustomInputSize.small => 8,
                CustomInputSize.medium => 10,
                CustomInputSize.large => 12,
              },
            ),
            child: Tooltip(
              message: '${widget.config.errorText}',
              showDuration: const Duration(seconds: 5),
              child: Text(
                '${widget.config.errorText}',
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

class DecimalTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }
    final newText = newValue.text;
    if (RegExp(r'^\d*\.?\d*$').hasMatch(newText)) {
      return newValue;
    }
    return oldValue; // Rechaza la entrada si no coincide con el patrón
  }
}
