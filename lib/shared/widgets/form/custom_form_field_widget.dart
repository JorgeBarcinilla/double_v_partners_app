import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/form/fields/reactive_custom_datepicker_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/fields/reactive_custom_input_text_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/fields/reactive_custom_select_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/fields/reactive_custom_switch_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/fields/reactive_hidden_field_widget.dart';
import 'package:double_v_partners_app/shared/widgets/input/custom_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomFormFieldWidget<T> extends StatelessWidget {
  final String? label;
  final T? value;
  final bool? disabled;
  final bool? readOnly;
  final String formControlName;
  final List<Validator> validators;
  final int flex;
  final CustomFormFieldType<T> type;
  final Widget Function(BuildContext, Widget)? builder;
  final Function(FormGroup? formGroup, CustomFormControl<T> control)? onChanged;
  final String? Function(Map<String, Object> validationMessages)? errorParser;
  final bool pristineValidation;

  const CustomFormFieldWidget({
    super.key,
    required this.type,
    required this.formControlName,
    this.disabled,
    this.readOnly,
    this.value,
    this.validators = const [],
    this.flex = 1,
    this.label,
    this.builder,
    this.onChanged,
    this.errorParser,
    this.pristineValidation = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex, //field.customFormField.flex,
      child: Container(
        margin: const EdgeInsets.all(4),
        child:
            builder?.call(context, _buildField(context)) ??
            _buildField(context),
      ),
    );
  }

  ReactiveFormField _buildField(BuildContext context) {
    switch (type.type) {
      case CustomFormFieldTypeEnum.inputText:
        return ReactiveCustomInputTextWidget<T>(
          formControlName: formControlName,
          onChanged: onChanged,
          errorParser: errorParser,
          pristineValidation: pristineValidation,
          config: type.inputTextConfig.copyWith(labelText: label),
        );
      case CustomFormFieldTypeEnum.inputNumber:
        return ReactiveCustomInputTextWidget<T>(
          formControlName: formControlName,
          onChanged: onChanged,
          errorParser: errorParser,
          pristineValidation: pristineValidation,
          config: type.inputNumberConfig.copyWith(labelText: label),
        );
      case CustomFormFieldTypeEnum.datepicker:
        return ReactiveCustomDatePickerWidget<T>(
          formControlName: formControlName,
          onChanged: onChanged,
          errorParser: errorParser,
          config: type.datepickerConfig.copyWith(
            fieldConfig:
                type.datepickerConfig.fieldConfig?.copyWith(labelText: label) ??
                CustomInputConfig(labelText: label),
          ),
        );
      case CustomFormFieldTypeEnum.select:
        return ReactiveCustomSelectWidget<T>(
          formControlName: formControlName,
          pristineValidation: pristineValidation,
          onChanged: onChanged,
          config: type.selectConfig.copyWith(labelText: label),
        );
      case CustomFormFieldTypeEnum.toggle:
        return ReactiveCustomSwitchWidget<T>(
          formControlName: formControlName,
          onChanged: onChanged,
          config: type.toggleConfig.copyWith(labelText: label ?? ''),
        );
      case CustomFormFieldTypeEnum.hidden:
        return ReactiveHiddenFieldWidget(formControlName: formControlName);
    }
  }
}
