import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/input/custom_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ReactiveCustomInputTextWidget<T> extends ReactiveFormField<T, String> {
  final TextEditingController? _textController;
  final int fractionDigits;
  @override
  ReactiveCustomInputTextWidget({
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.valueAccessor,
    super.showErrors,
    super.focusNode,
    required CustomInputConfig config,
    String? Function(Map<String, Object> validationMessages)? errorParser,
    bool pristineValidation = false,
    Function(FormGroup? formGroup, CustomFormControl<T> control)? onChanged,
  }) : _textController = config.controller,
       fractionDigits = config.fractionDigits,
       super(
         builder: (field) {
           final state = field as _ReactiveCustomInputTextState<T>;
           return CustomInputWidget(
             config: config.copyWith(
               enabled: field.control.enabled && !field.control.readOnly,
               controller: state._textController,
               errorText: field.control.errors.isNotEmpty
                   ? field.control.dirty || pristineValidation
                         ? errorParser?.call(field.control.errors) ??
                               CustomFormControl.errorParser(
                                 field.control.errors,
                               )
                         : null
                   : null,
               focusNode: state.focusNode,
               onChanged: (value) {
                 field.didChange(value);
                 onChanged?.call(
                   state.findRootFormGroup(field.control),
                   field.control,
                 );
               },
             ),
           );
         },
       );

  @override
  ReactiveFormFieldState<T, String> createState() =>
      _ReactiveCustomInputTextState<T>();
}

class _ReactiveCustomInputTextState<T>
    extends ReactiveFocusableFormFieldState<T, String> {
  late TextEditingController _textController;

  @override
  CustomFormControl<T> get control => super.control as CustomFormControl<T>;

  @override
  void initState() {
    super.initState();
    _initializeTextController();
  }

  @override
  void onControlValueChanged(dynamic value) {
    final effectiveValue = (value == null) ? '' : value.toString();
    _textController.value = _textController.value.copyWith(
      text: effectiveValue,
      selection: TextSelection.collapsed(offset: effectiveValue.length),
      composing: TextRange.empty,
    );

    super.onControlValueChanged(value);
  }

  @override
  ControlValueAccessor<T, String> selectValueAccessor() {
    final currentWidget = widget as ReactiveCustomInputTextWidget<T>;
    if (control is CustomFormControl<int>) {
      return IntValueAccessor() as ControlValueAccessor<T, String>;
    } else if (control is CustomFormControl<double>) {
      return DoubleValueAccessor(fractionDigits: currentWidget.fractionDigits)
          as ControlValueAccessor<T, String>;
    } else if (control is CustomFormControl<DateTime>) {
      return DateTimeValueAccessor() as ControlValueAccessor<T, String>;
    } else if (control is CustomFormControl<TimeOfDay>) {
      return TimeOfDayValueAccessor() as ControlValueAccessor<T, String>;
    } else if (control is CustomFormControl<num>) {
      return DoubleValueAccessor() as ControlValueAccessor<T, String>;
    }

    return super.selectValueAccessor();
  }

  void _initializeTextController() {
    final initialValue = value;
    final currentWidget = widget as ReactiveCustomInputTextWidget<T>;
    _textController = (currentWidget._textController != null)
        ? currentWidget._textController!
        : TextEditingController();
    _textController.text = initialValue == null ? '' : initialValue.toString();
  }

  FormGroup? Function(AbstractControl<T>) get findRootFormGroup =>
      (AbstractControl<T> control) =>
          CustomFormControl.findRootFormGroup(control);

  @override
  void dispose() {
    final currentWidget = widget as ReactiveCustomInputTextWidget<T>;
    if (currentWidget._textController == null) {
      _textController.dispose();
    }
    super.dispose();
  }
}
