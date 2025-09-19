import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/selects/custom_select_widget.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ReactiveCustomSelectWidget<T> extends ReactiveFormField<T, T> {
  @override
  ReactiveCustomSelectWidget({
    super.key,
    super.formControlName,
    super.formControl,
    super.focusNode,
    super.validationMessages,
    super.showErrors,
    String? Function(Map<String, Object> validationMessages)? errorParser,
    required CustomSelectConfig<T> config,
    bool pristineValidation = false,
    Function(FormGroup? formGroup, CustomFormControl<T> control)? onChanged,
  }) : super(
         builder: (field) {
           return CustomSelectWidget<T>(
             config: config.copyWith(
               value: field.value,
               errorText: field.control.errors.isNotEmpty
                   ? field.control.dirty || pristineValidation
                         ? errorParser?.call(field.control.errors) ??
                               CustomFormControl.errorParser(
                                 field.control.errors,
                               )
                         : null
                   : null,
               focusNode: field.focusNode,
               onChanged: (value) {
                 field.didChange(value);
                 onChanged?.call(
                   CustomFormControl.findRootFormGroup(field.control),
                   field.control as CustomFormControl<T>,
                 );
               },
             ),
           );
         },
       );
}
