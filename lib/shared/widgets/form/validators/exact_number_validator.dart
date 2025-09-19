import 'package:double_v_partners_app/shared/widgets/form/validators/custom_form_validators.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ExactNumberValidator<T> extends Validator<T> {
  final T expectedNumber;
  final double tolerance;

  const ExactNumberValidator(this.expectedNumber, {this.tolerance = 0.0001})
    : super();

  @override
  Map<String, dynamic>? validate(AbstractControl<T> control) {
    if (control.value == null) return null;

    if (control.value is num && expectedNumber is num) {
      final actual = control.value as num;
      final expected = expectedNumber as num;

      if ((actual - expected).abs() > tolerance) {
        return {
          CustomFormValidationMessage.exactNumber: <String, dynamic>{
            CustomFormValidationMessage.exactNumber: expectedNumber,
            'actual': control.value,
          },
        };
      }
    }

    return null;
  }
}
