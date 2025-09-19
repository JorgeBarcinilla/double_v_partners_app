import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:double_v_partners_app/shared/widgets/input/custom_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'custom_datepicker_widget.freezed.dart';

@freezed
abstract class CustomDatePickerConfig with _$CustomDatePickerConfig {
  const factory CustomDatePickerConfig({
    @Default(false) bool disabled,
    CustomInputConfig? fieldConfig,
    DateTime? value,
    String? format,
    DateTime? minDate,
    DateTime? maxDate,
    void Function(DateTime?)? onChanged,
  }) = _CustomDatePickerConfig;
}

class CustomDatepickerWidget extends StatelessWidget {
  final CustomDatePickerConfig config;
  const CustomDatepickerWidget({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    final value = config.value;
    final locale = Localizations.localeOf(context);
    /*final controller =
        config.fieldConfig?.controller ?? TextEditingController();
    controller.text = value != null
        ? DateFormat(
            config.format ?? 'd MMMM y',
            locale.languageCode,
          ).format(value)
        : '';*/
    return CustomInputWidget(
      config:
          (config.fieldConfig?.copyWith(enabled: !config.disabled) ??
                  CustomInputConfig(enabled: !config.disabled))
              .copyWith(
                enableDidUpdateWidget: true,
                readOnly: true,
                onTap: config.disabled
                    ? null
                    : () => _showDatePicker(context: context, config: config),
                value: value != null
                    ? DateFormat(
                        config.format ?? 'd MMMM y',
                        locale.languageCode,
                      ).format(value)
                    : '',
                suffixIcon: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: appBorderRadius,
                    onTap: config.disabled
                        ? null
                        : config.fieldConfig?.controller?.text.isNotEmpty ??
                              false
                        ? () {
                            config.onChanged?.call(null);
                            _showDatePicker(context: context, config: config);
                          }
                        : () =>
                              _showDatePicker(context: context, config: config),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(borderRadius: appBorderRadius),
                      child: Icon(
                        config.fieldConfig?.controller?.text.isNotEmpty ?? false
                            ? Icons.close
                            : Icons.calendar_today,
                        color:
                            config.fieldConfig?.controller?.text.isNotEmpty ??
                                false
                            ? Colors.red
                            : Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
    );
  }

  Future<void> _showDatePicker({
    required BuildContext context,
    required CustomDatePickerConfig config,
  }) async {
    final locale = Localizations.localeOf(context);
    final date = await showDatePicker(
      context: context,
      locale: locale,
      initialDate: DateTime.now(),
      firstDate: config.minDate ?? DateTime(1900),
      lastDate: config.maxDate ?? DateTime(2100),
    );
    if (date != null) {
      config.onChanged?.call(date);
    }
  }
}
