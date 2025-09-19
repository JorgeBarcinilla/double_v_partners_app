import 'package:double_v_partners_app/shared/widgets/form/validators/exact_number_validator.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomFormValidators {
  static Validator<T> exactNumber<T>(T expectedNumber) =>
      ExactNumberValidator<T>(expectedNumber);
}

class CustomFormValidationMessage {
  /// Key text for required validation message.
  static const String exactNumber = 'exactNumber';
}
