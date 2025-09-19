import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/features/user/presentation/controllers/user_controller.dart';
import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/form/custom_form_field_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/custom_form_widget.dart';
import 'package:double_v_partners_app/shared/widgets/input/custom_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AddLocationWidget extends ConsumerWidget {
  const AddLocationWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Text(
          'Agregar Ubicación',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        CustomFormWidget(
          fields: [
            [
              CustomFormFieldWidget(
                type: CustomFormFieldType.inputText(),
                formControlName: 'country',
                label: 'País',
                validators: [Validators.required],
              ),
              CustomFormFieldWidget(
                type: CustomFormFieldType.inputText(),
                formControlName: 'state',
                label: 'Estado',
                validators: [Validators.required],
              ),
            ],
            [
              CustomFormFieldWidget(
                type: CustomFormFieldType.inputText(),
                formControlName: 'city',
                label: 'Ciudad',
                validators: [Validators.required],
              ),
              CustomFormFieldWidget(
                type: CustomFormFieldType.inputText(
                  config: const CustomInputConfig(
                    format: CustomInputFormat.number,
                  ),
                ),
                formControlName: 'zipCode',
                label: 'Código Postal',
              ),
            ],
            [
              CustomFormFieldWidget(
                type: CustomFormFieldType.inputText(),
                formControlName: 'address',
                label: 'Dirección',
                validators: [Validators.required],
              ),
            ],
          ],
          submitLabel: 'Agregar',
          onSubmit: (form) async {
            final userLocation = CreateUserLocationDto.fromJson(form.value);
            ref
                .read(userLocationControllerProvider.notifier)
                .addLocation(userLocation);
            Navigator.of(context).pop(userLocation);
          },
          cancelLabel: 'Cancelar',
          onCancel: (form) async {
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
