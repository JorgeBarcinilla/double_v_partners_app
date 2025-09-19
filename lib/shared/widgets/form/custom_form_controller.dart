import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'custom_form_controller.freezed.dart';
part 'custom_form_controller.g.dart';

enum CustomFormStatus { initial, loading, error }

@freezed
abstract class CustomFormState with _$CustomFormState {
  const factory CustomFormState({
    required FormGroup form,
    required List<List<CustomFormField>> fields,
    required CustomFormStatus status,
  }) = _CustomFormState;

  factory CustomFormState.init({required List<List<CustomFormField>> fields}) =>
      CustomFormState(
        form: FormGroup(
          fields
              .expand((f) => f)
              .toList()
              .asMap()
              .map((key, field) => MapEntry(field.name, field.control)),
        ),
        fields: fields,
        status: CustomFormStatus.initial,
      );
}

@riverpod
class CustomFormController extends _$CustomFormController {
  @override
  CustomFormState build(List<List<CustomFormField>> fields) =>
      CustomFormState.init(fields: fields);

  Future<void> submit(
    FutureOr<void> Function(Map<String, dynamic>) onSubmit,
  ) async {
    if (!state.form.valid) {
      state.form.markAllAsTouched();
      return;
    }

    updateState(state.copyWith(status: CustomFormStatus.loading));
    try {
      await onSubmit(state.form.value);
      reset();
    } catch (e) {
      updateState(state.copyWith(status: CustomFormStatus.error));
      rethrow;
    }
  }

  void reset({FutureOr<void> Function()? onReset}) {
    state.form.reset();
    updateState(state.copyWith(status: CustomFormStatus.initial));
    onReset?.call();
  }

  void addField(CustomFormField field) {
    if (state.form.contains(field.name)) return;
    state.form.controls[field.name] = field.control;
    updateState(
      state.copyWith(
        fields: [
          ...state.fields,
          [field],
        ],
      ),
    );
  }

  void removeField(String name) {
    state.form.removeControl(name);
    updateState(
      state.copyWith(
        fields: state.fields
            .map((f) => f.where((field) => field.name != name).toList())
            .toList(),
      ),
    );
  }

  void updateState(CustomFormState newState) {
    state = newState;
  }
}
