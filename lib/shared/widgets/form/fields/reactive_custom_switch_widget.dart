import 'package:flutter/material.dart';
import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/switch/custom_switch_widget.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ReactiveCustomSwitchWidget<T> extends ReactiveFormField<T, bool> {
  @override
  ReactiveCustomSwitchWidget({
    super.key,
    super.formControlName,
    super.formControl,
    super.focusNode,
    required CustomSwitchConfig config,
    Function(FormGroup? formGroup, CustomFormControl<T> control)? onChanged,
  }) : super(
         builder: (field) {
           final state = field as _ReactiveCustomSwitchState<T>;
           return CustomSwitchWidget(
             key: state._switchKey,
             config: config.copyWith(
               disabled: field.control.disabled,
               focusNode: field.focusNode,
               value: field.value ?? false,
               onChanged: (value) {
                 field.didChange(value);
                 onChanged?.call(
                   CustomFormControl.findRootFormGroup(field.control),
                   field.control,
                 );
               },
             ),
           );
         },
       );

  @override
  ReactiveFormFieldState<T, bool> createState() =>
      _ReactiveCustomSwitchState<T>();
}

class _ReactiveCustomSwitchState<T>
    extends ReactiveFocusableFormFieldState<T, bool> {
  final GlobalKey<CustomSwitchWidgetState> _switchKey = GlobalKey();

  @override
  CustomFormControl<T> get control => super.control as CustomFormControl<T>;

  @override
  void onControlValueChanged(dynamic value) {
    final effectiveValue = value is bool ? value : false;

    _switchKey.currentState?.updateValue(effectiveValue);

    super.onControlValueChanged(value);
  }
}
