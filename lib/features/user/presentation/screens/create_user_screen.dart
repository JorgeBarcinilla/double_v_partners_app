import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/features/user/presentation/controllers/user_controller.dart';
import 'package:double_v_partners_app/features/user/presentation/widgets/add_location_widget.dart';
import 'package:double_v_partners_app/features/user/presentation/widgets/user_location_card_widget.dart';
import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/bottom_sheet/custom_bottom_sheet_widget.dart';
import 'package:double_v_partners_app/shared/widgets/button/custom_button_widget.dart';
import 'package:double_v_partners_app/shared/widgets/datepicker/custom_datepicker_widget.dart';
import 'package:double_v_partners_app/shared/widgets/empty/empty_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/custom_form_field_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/custom_form_widget.dart';
import 'package:double_v_partners_app/shared/widgets/snackbar/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CreateUserScreen extends ConsumerWidget {
  static const String routeName = 'create_user';
  const CreateUserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      child: CustomFormWidget(
        expanded: true,
        fields: [
          [
            CustomFormFieldWidget(
              flex: 5,
              type: CustomFormFieldType.inputText(),
              formControlName: 'name',
              label: 'Nombre',
              validators: [Validators.required],
            ),
            CustomFormFieldWidget(
              flex: 6,
              type: CustomFormFieldType.inputText(),
              formControlName: 'lastName',
              label: 'Apellidos',
              validators: [Validators.required],
            ),
          ],
          [
            CustomFormFieldWidget(
              type: CustomFormFieldType.inputText(),
              formControlName: 'email',
              label: 'Correo',
              validators: [Validators.required, Validators.email],
            ),
          ],
          [
            CustomFormFieldWidget(
              type: CustomFormFieldType.datepicker(
                config: CustomDatePickerConfig(maxDate: DateTime.now()),
              ),
              formControlName: 'birthDate',
              label: 'Fecha de Nacimiento',
              validators: [Validators.required],
            ),
          ],
          [
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Direcciones',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        CustomButtonWidget(
                          size: CustomButtonSize.small,
                          label: 'Agregar',
                          type: CustomButtonType.alternate,
                          onTap: () {
                            showCustomBottomSheet(
                              context,
                              AddLocationWidget(),
                              isDismissible: false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  AddressesContainerWidget(),
                ],
              ),
            ),
          ],
        ],
        submitLabel: 'Guardar',
        onSubmit: (form) async {
          final createUser = CreateUserDto.fromJson(form.value).copyWith(
            locations: ref
                .read(userLocationControllerProvider.notifier)
                .asCreateDto(),
          );
          await ref
              .read(usersControllerProvider.notifier)
              .createUser(createUser)
              .catchError((error) {
                showCustomSnackBar(
                  label: 'Error al crear el usuario',
                  backgroundColor: Colors.red,
                );
                throw error;
              });
          showCustomSnackBar(
            label: 'Usuario creado!',
            backgroundColor: Colors.green,
          );
          form.reset();
          ref.read(userLocationControllerProvider.notifier).clear();
        },
        cancelLabel: 'Limpiar',
        onCancel: (form) async {
          form.reset();
          ref.read(userLocationControllerProvider.notifier).clear();
        },
      ),
    );
  }
}

class AddressesContainerWidget extends ConsumerWidget {
  const AddressesContainerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locations = ref.watch(userLocationControllerProvider);
    return Container(
      width: double.infinity,
      height: 300,
      padding: const EdgeInsets.all(4),
      child: locations.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 20,
                ),
                child: EmptyWidget(text: 'No hay direcciones agregadas'),
              ),
            )
          : ListView.separated(
              itemBuilder: (context, index) {
                final item = locations[index];
                return UserLocationCardWidget(
                  item: item,
                  onDelete: () {
                    ref
                        .read(userLocationControllerProvider.notifier)
                        .removeLocation(index);
                  },
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 4),
              itemCount: locations.length,
            ),
    );
  }
}
