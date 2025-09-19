import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/datepicker/custom_datepicker_widget.dart';
import 'package:double_v_partners_app/shared/widgets/input/custom_input_widget.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ReactiveCustomDatePickerWidget<T> extends ReactiveFormField<T, DateTime> {
  @override
  ReactiveCustomDatePickerWidget({
    super.key,
    super.formControlName,
    super.formControl,
    super.validationMessages,
    super.valueAccessor,
    super.showErrors,
    super.focusNode,
    String? Function(Map<String, Object> validationMessages)? errorParser,
    required CustomDatePickerConfig config,
    bool pristineValidation = false,
    Function(FormGroup? formGroup, CustomFormControl<T> control)? onChanged,
  }) : super(
         builder: (field) {
           final state = field as _ReactiveCustomDatePickerState<T>;
           return CustomDatepickerWidget(
             config: config.copyWith(
               disabled: field.control.disabled,
               value: state.value,
               fieldConfig:
                   config.fieldConfig?.copyWith(
                     errorText: field.control.errors.isNotEmpty
                         ? field.control.dirty || pristineValidation
                               ? errorParser?.call(field.control.errors) ??
                                     CustomFormControl.errorParser(
                                       field.control.errors,
                                     )
                               : null
                         : null,
                     focusNode: state.focusNode,
                   ) ??
                   CustomInputConfig(
                     focusNode: state.focusNode,
                     errorText: field.control.dirty
                         ? errorParser?.call(state.control.errors) ??
                               CustomFormControl.errorParser(
                                 field.control.errors,
                               )
                         : null,
                   ),
               onChanged: (value) {
                 state.didChange(value);
                 onChanged?.call(
                   CustomFormControl.findRootFormGroup(state.control),
                   state.control,
                 );
               },
             ),
           );
         },
       );

  @override
  ReactiveFormFieldState<T, DateTime> createState() =>
      _ReactiveCustomDatePickerState<T>();
}

class _ReactiveCustomDatePickerState<T>
    extends ReactiveFormFieldState<T, DateTime> {
  @override
  CustomFormControl<T> get control => super.control as CustomFormControl<T>;

  @override
  ControlValueAccessor<T, DateTime> selectValueAccessor() {
    if (control is CustomFormControl<String>) {
      return Iso8601DateTimeValueAccessor()
          as ControlValueAccessor<T, DateTime>;
    } else if (control is CustomFormControl<DateTime>) {
      return super.selectValueAccessor();
    }

    throw ValueAccessorException(
      'Invalid widget binding. ReactiveDatePicker '
      'widget must be bound to a control that inherited from '
      'AbstractControl<String> or AbstractControl<DateTime>. '
      'Control of type: ${control.runtimeType} is not valid.',
    );
  }
}
