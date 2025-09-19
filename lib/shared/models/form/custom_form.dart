import 'package:double_v_partners_app/shared/widgets/datepicker/custom_datepicker_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/validators/custom_form_validators.dart';
import 'package:double_v_partners_app/shared/widgets/input/custom_input_widget.dart';
import 'package:double_v_partners_app/shared/widgets/selects/custom_select_widget.dart';
import 'package:double_v_partners_app/shared/widgets/switch/custom_switch_widget.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomFormControl<T> extends FormControl<T> {
  bool _readOnly;

  CustomFormControl({
    bool readOnly = false,
    super.value,
    super.validators,
    super.asyncValidators,
    super.asyncValidatorsDebounceTime,
    super.touched,
    super.disabled,
  }) : _readOnly = readOnly;

  bool get readOnly => _readOnly;

  set readOnly(bool value) {
    if (_readOnly != value) {
      _readOnly = value;
      markAsTouched();
      updateValueAndValidity();
    }
  }

  static FormGroup? findRootFormGroup<U>(AbstractControl<U> control) {
    final parent = control.parent;
    if (parent != null) return findRootFormGroup(parent);
    return control is FormGroup ? control as FormGroup : null;
  }

  static String? errorParser(Map<String, Object> validationMessages) {
    if (validationMessages.isEmpty) return null;
    switch (validationMessages.keys.first) {
      case CustomFormValidationMessage.exactNumber:
        return 'El número esperado es ${(validationMessages.values.first as Map)[CustomFormValidationMessage.exactNumber].toString()}';
      case ValidationMessage.required:
        return 'Este campo es obligatorio';
      case ValidationMessage.email:
        return 'El correo electrónico no es válido';
      case ValidationMessage.minLength:
        return 'La longitud mínima es de ${(validationMessages.values.first as Map)[ValidationMessage.minLength].toString()} caracteres';
      case ValidationMessage.maxLength:
        return 'La longitud máxima es de ${(validationMessages.values.first as Map)[ValidationMessage.maxLength].toString()} caracteres';
      case ValidationMessage.min:
        return 'El valor mínimo es ${(validationMessages.values.first as Map)[ValidationMessage.min].toString()}';
      case ValidationMessage.max:
        return 'El valor máximo es ${(validationMessages.values.first as Map)[ValidationMessage.max].toString()}';
      case ValidationMessage.pattern:
        return 'El formato no es válido';
      case ValidationMessage.mustMatch:
        return 'Los campos no coinciden';
      case ValidationMessage.number:
        return 'El valor debe ser un número';
      case ValidationMessage.creditCard:
        return 'El número de tarjeta de crédito no es válido';
      case ValidationMessage.requiredTrue:
        return 'Este campo debe ser verdadero';
      case ValidationMessage.equals:
        return 'Los valores no son iguales';
      case ValidationMessage.compare:
        return 'El valor no cumple la comparación requerida';
      case ValidationMessage.contains:
        return 'El valor debe contener ${(validationMessages.values.first as Map)[ValidationMessage.contains].toString()}';
      case ValidationMessage.any:
        return 'El valor debe ser uno de los siguientes: ${(validationMessages.values.first as Map)[ValidationMessage.any].toString()}';
      default:
        return 'Error de validación desconocido';
    }
  }
}

enum CustomFormFieldTypeEnum {
  datepicker,
  hidden,
  inputText,
  inputNumber,
  select,
  toggle,
}

class CustomFormFieldType<T> {
  final CustomFormFieldTypeEnum type;
  late final CustomInputConfig inputTextConfig;
  late final CustomInputConfig inputNumberConfig;
  late final CustomSelectConfig<T> selectConfig;
  late final CustomDatePickerConfig datepickerConfig;
  late final CustomSwitchConfig toggleConfig;
  CustomFormFieldType._({
    required this.type,
    CustomInputConfig? inputConfig,
    CustomSelectConfig<T>? selectConfig,
    CustomDatePickerConfig? datepickerConfig,
    CustomSwitchConfig? toggleConfig,
  }) {
    inputTextConfig = inputConfig ?? CustomInputConfig();
    inputNumberConfig =
        inputConfig ?? CustomInputConfig(format: CustomInputFormat.number);
    this.selectConfig = selectConfig ?? CustomSelectConfig<T>();
    this.datepickerConfig = datepickerConfig ?? CustomDatePickerConfig();
    this.toggleConfig = toggleConfig ?? CustomSwitchConfig();
  }

  CustomFormControl<T> buildControl({
    T? initialValue,
    List<Validator>? validators,
    List<AsyncValidator>? asyncValidators,
    bool? disabled,
    bool? readOnly,
    bool? touched,
  }) {
    return CustomFormControl<T>(
      value: initialValue,
      validators: validators ?? [],
      asyncValidators: asyncValidators ?? [],
      disabled: disabled ?? false,
      touched: touched ?? false,
      readOnly: readOnly ?? false,
    );
  }

  static CustomFormFieldType<String> inputText({CustomInputConfig? config}) {
    return CustomFormFieldType<String>._(
      type: CustomFormFieldTypeEnum.inputText,
      inputConfig: config,
    );
  }

  static CustomFormFieldType<int> inputIntNumber({CustomInputConfig? config}) {
    return CustomFormFieldType<int>._(
      type: CustomFormFieldTypeEnum.inputNumber,
      inputConfig: config?.copyWith(format: CustomInputFormat.int),
    );
  }

  static CustomFormFieldType<double> inputDoubleNumber({
    int? fractionDigits,
    CustomInputConfig? config,
  }) {
    return CustomFormFieldType<double>._(
      type: CustomFormFieldTypeEnum.inputNumber,
      inputConfig: config?.copyWith(
        format: CustomInputFormat.number,
        fractionDigits: fractionDigits ?? 1,
      ),
    );
  }

  static CustomFormFieldType<U> select<U>({
    required List<CustomItemSelectField<U>> items,
    CustomSelectConfig<U>? config,
  }) {
    return CustomFormFieldType<U>._(
      type: CustomFormFieldTypeEnum.select,
      selectConfig:
          config?.copyWith(
            items: items
                .map(
                  (i) => DropdownMenuItem(value: i.value, child: Text(i.label)),
                )
                .toList(),
          ) ??
          CustomSelectConfig(
            items: items
                .map(
                  (i) => DropdownMenuItem(value: i.value, child: Text(i.label)),
                )
                .toList(),
          ),
    );
  }

  static CustomFormFieldType<DateTime> datepicker({
    CustomDatePickerConfig? config,
  }) {
    return CustomFormFieldType<DateTime>._(
      type: CustomFormFieldTypeEnum.datepicker,
      datepickerConfig: config,
    );
  }

  static CustomFormFieldType<bool> toggle({CustomSwitchConfig? config}) {
    return CustomFormFieldType<bool>._(
      type: CustomFormFieldTypeEnum.toggle,
      toggleConfig: config?.copyWith(),
    );
  }

  static CustomFormFieldType<U> hidden<U>() {
    return CustomFormFieldType<U>._(type: CustomFormFieldTypeEnum.hidden);
  }
}

class CustomItemSelectField<T> {
  final String label;
  final T value;

  CustomItemSelectField({required this.label, required this.value});
}

class CustomFormField<T> {
  final String label;
  final String name;
  final int flex;
  final CustomFormFieldTypeEnum type;
  final T? initialValue;
  late final FormControl<T> _control;
  final List<CustomItemSelectField<T>> items;
  final List<Validator>? validators;
  late final CustomSelectConfig selectConfig;
  late final CustomInputConfig inputConfig;
  late final CustomDatePickerConfig datepickerConfig;
  late final CustomSwitchConfig toggleConfig;

  CustomFormField._({
    required this.label,
    required this.name,
    required this.flex,
    required this.type,
    required this.items,
    this.initialValue,
    CustomSelectConfig? selectConfig,
    CustomInputConfig? inputConfig,
    CustomDatePickerConfig? datepickerConfig,
    CustomSwitchConfig? toggleConfig,
    this.validators,
  }) {
    this.toggleConfig = toggleConfig ?? CustomSwitchConfig(labelText: label);
    this.inputConfig = inputConfig ?? CustomInputConfig(labelText: label);
    this.datepickerConfig =
        datepickerConfig ??
        CustomDatePickerConfig(fieldConfig: this.inputConfig);
    this.selectConfig =
        selectConfig ??
        CustomSelectConfig(
          floatingLabel: false,
          labelText: label,
          items: items
              .map(
                (i) =>
                    DropdownMenuItem<T>(value: i.value, child: Text(i.label)),
              )
              .toList(),
        );
    _control = FormControl<T>(
      validators: validators ?? [],
      value: initialValue,
    );
  }

  FormControl<T> get control => _control;

  static CustomFormField<String> inputText({
    required String label,
    required String name,
    String? initialValue,
    int flex = 1,
    List<Validator>? validators,
    CustomInputConfig? config,
  }) {
    return CustomFormField._(
      label: label,
      name: name,
      flex: flex,
      type: CustomFormFieldTypeEnum.inputText,
      initialValue: initialValue,
      items: const [],
      validators: validators,
      inputConfig: config?.copyWith(labelText: label),
    );
  }

  static CustomFormField<num> inputNumber({
    required String label,
    required String name,
    num? initialValue,
    int flex = 1,
    List<Validator>? validators,
    CustomInputConfig? config,
  }) {
    return CustomFormField._(
      label: label,
      name: name,
      initialValue: initialValue,
      flex: flex,
      type: CustomFormFieldTypeEnum.inputNumber,
      items: const [],
      validators: validators,
      inputConfig:
          config?.copyWith(
            labelText: label,
            format: CustomInputFormat.number,
          ) ??
          CustomInputConfig(labelText: label, format: CustomInputFormat.number),
    );
  }

  static CustomFormField<U> select<U>({
    required String label,
    required String name,
    U? initialValue,
    int flex = 1,
    required List<CustomItemSelectField<U>> items,
    List<Validator>? validators,
    CustomSelectConfig? config,
  }) {
    final itemsParsed = items
        .map((i) => DropdownMenuItem<U>(value: i.value, child: Text(i.label)))
        .toList();
    return CustomFormField<U>._(
      label: label,
      name: name,
      flex: flex,
      initialValue: initialValue,
      type: CustomFormFieldTypeEnum.select,
      items: items,
      validators: validators,
      selectConfig:
          config?.copyWith(labelText: label, items: itemsParsed) ??
          CustomSelectConfig(labelText: label, items: itemsParsed),
    );
  }

  static CustomFormField<DateTime> datepicker({
    required String label,
    required String name,
    DateTime? initialValue,
    int flex = 1,
    List<Validator>? validators,
    CustomDatePickerConfig? config,
  }) {
    return CustomFormField._(
      label: label,
      name: name,
      initialValue: initialValue,
      flex: flex,
      type: CustomFormFieldTypeEnum.datepicker,
      items: const [],
      validators: validators,
      datepickerConfig: config,
    );
  }

  static CustomFormField<bool> toggle({
    required String label,
    required String name,
    required bool initialValue,
    int flex = 1,
    List<Validator>? validators,
    CustomSwitchConfig? config,
  }) {
    return CustomFormField._(
      label: label,
      name: name,
      initialValue: initialValue,
      flex: flex,
      type: CustomFormFieldTypeEnum.toggle,
      items: const [],
      validators: validators,
      toggleConfig: config?.copyWith(labelText: label),
    );
  }

  static CustomFormField<U> hidden<U>({
    required String name,
    U? initialValue,
    List<Validator>? validators,
  }) {
    return CustomFormField._(
      label: '',
      name: name,
      initialValue: initialValue,
      flex: 0,
      type: CustomFormFieldTypeEnum.hidden,
      items: const [],
      validators: validators,
    );
  }
}
