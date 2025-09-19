import 'dart:async';

import 'package:double_v_partners_app/shared/models/form/custom_form.dart';
import 'package:double_v_partners_app/shared/widgets/button/custom_button_widget.dart';
import 'package:double_v_partners_app/shared/widgets/form/custom_form_controller.dart';
import 'package:double_v_partners_app/shared/widgets/form/custom_form_field_widget.dart';
import 'package:double_v_partners_app/shared/widgets/loading/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomFormWidget extends ConsumerWidget {
  final FormGroup? formGroup;
  final Widget? title;
  final List<List<Widget>> fields;
  final Map<String, List<CustomFormWidget>>? formChildren;
  final Widget Function(BuildContext, Stream<FormGroup>)? header;
  final Widget Function(BuildContext, Stream<FormGroup>)? footer;
  final String? submitLabel;
  final Future<void> Function(FormGroup)? onSubmit;
  final String? cancelLabel;
  final Future<void> Function(FormGroup)? onCancel;
  final CustomFormStatus status = CustomFormStatus.initial;
  final Widget Function(BuildContext, Widget)? builder;
  final CrossAxisAlignment? crossAxisAlignment;
  final bool expanded;
  late final Map<String, Map<String, dynamic>> _formChildrenGroups;

  CustomFormWidget({
    super.key,
    this.fields = const [],
    this.formGroup,
    this.onSubmit,
    this.title,
    this.formChildren,
    this.crossAxisAlignment,
    this.footer,
    this.header,
    this.submitLabel,
    this.cancelLabel,
    this.onCancel,
    this.builder,
    this.expanded = false,
  }) {
    _formChildrenGroups =
        formChildren?.map((key, forms) {
          final groups = forms.map((form) => form.buildFormGroup()).toList();
          return MapEntry(key, {
            'formArray': FormArray(groups),
            'groups': groups,
          });
        }) ??
        {};
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final buildedFormGroup = formGroup ?? buildFormGroup();
    return builder?.call(context, _buildForm(context, buildedFormGroup)) ??
        _buildForm(context, buildedFormGroup);
  }

  Widget _buildForm(BuildContext context, FormGroup formGroup) {
    final main = SingleChildScrollView(
      child: Column(
        children: [
          ..._buildFields(fields: fields),
          if (formChildren?.isNotEmpty == true)
            ..._formChildrenGroups.entries.expand((entry) {
              final groups = entry.value['groups'] as List<FormGroup>;
              final widgets = formChildren?[entry.key] ?? [];
              return List.generate(widgets.length, (i) {
                return Container(
                  margin: const EdgeInsets.all(4),
                  child: CustomFormWidget(
                    key: widgets[i].key,
                    crossAxisAlignment: widgets[i].crossAxisAlignment,
                    fields: widgets[i].fields,
                    formGroup: groups[i],
                    formChildren: widgets[i].formChildren,
                    title: widgets[i].title,
                    footer: widgets[i].footer,
                    header: widgets[i].header,
                    submitLabel: widgets[i].submitLabel,
                    cancelLabel: widgets[i].cancelLabel,
                    onSubmit: widgets[i].onSubmit,
                    onCancel: widgets[i].onCancel,
                    builder: widgets[i].builder,
                  ),
                );
              });
            }),
        ],
      ),
    );
    return _CustomRectiveForm(
      formGroup: formGroup,
      child: Column(
        children: [
          if (title != null) ...[title!, const SizedBox(height: 4)],
          if (header != null)
            Container(
              child: header?.call(
                context,
                formGroup.valueChanges.map((_) => formGroup),
              ),
            ),
          expanded ? Expanded(child: main) : main,
          if (footer != null)
            Container(
              child: footer?.call(
                context,
                formGroup.valueChanges.map((_) => formGroup),
              ),
            ),
          if (onSubmit != null || onCancel != null)
            Column(
              children: [
                const SizedBox(height: 16),
                ReactiveFormConsumer(
                  builder: (_, f, __) => f.disabled
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [LoadingWidget()],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (onCancel != null)
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: CustomButtonWidget(
                                  label: cancelLabel ?? 'Cancelar',
                                  type: CustomButtonType.alternate,
                                  backgroundColor: Colors.red,
                                  onTap: f.pending
                                      ? null
                                      : () {
                                          onCancel?.call(f);
                                        },
                                ),
                              ),
                            if (onSubmit != null)
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: CustomButtonWidget(
                                  label: submitLabel ?? 'Guardar',
                                  loading: f.pending,
                                  onTap: f.pending || f.invalid || f.pristine
                                      ? null
                                      : () async {
                                          f.markAsDisabled();
                                          await onSubmit?.call(f).whenComplete(
                                            () {
                                              f.markAsEnabled();
                                            },
                                          );
                                        },
                                ),
                              ),
                          ],
                        ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  List<Widget> _buildFields({required List<List<Widget>> fields}) {
    return fields
        .map(
          (rowField) => IntrinsicHeight(
            child: Row(
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: rowField.map((field) {
                return Visibility(
                  visible:
                      field is CustomFormFieldWidget && field.flex > 0 ||
                      field is! CustomFormFieldWidget,
                  child: field,
                );
              }).toList(),
            ),
          ),
        )
        .toList();
  }

  FormGroup buildFormGroup() {
    final fieldsExpanded = fields.expand((row) => row).toList();

    // Crear un mapa para almacenar los controles de formulario
    final mainFormGroup = FormGroup({
      ..._formChildrenGroups.map((key, entry) {
        return MapEntry(key, entry['formArray'] as FormArray);
      }),
    });

    if (fieldsExpanded.isEmpty) {
      return mainFormGroup;
    }

    void addPathToFormGroup<T>(
      List<String> segments,
      CustomFormControl<T> control,
      FormGroup currentLevel,
    ) {
      final key = segments.first;

      if (segments.length == 1) {
        currentLevel.addAll({
          ...currentLevel.controls,
          key: control,
        }); // puedes usar FormControl<String>() si lo deseas
      } else {
        if (!currentLevel.controls.containsKey(key)) {
          currentLevel.addAll({...currentLevel.controls, key: FormGroup({})});
        }

        final next = currentLevel.controls[key];
        if (next is FormGroup) {
          addPathToFormGroup(segments.sublist(1), control, next);
        } else {
          throw Exception("El nodo '$key' ya existe pero no es un FormGroup");
        }
      }
    }

    final fieldsWithType = fieldsExpanded
        .whereType<CustomFormFieldWidget>()
        .toList();
    for (final field in fieldsWithType) {
      final segments = field.formControlName.split('.');
      final control = field.type.buildControl(
        initialValue: field.value,
        validators: field.validators,
        disabled: field.disabled,
        readOnly: field.readOnly,
      );
      addPathToFormGroup(segments, control, mainFormGroup);
    }
    return mainFormGroup;
  }
}

class _CustomRectiveForm extends StatelessWidget {
  final FormGroup formGroup;
  final Widget child;
  const _CustomRectiveForm({required this.formGroup, required this.child});

  @override
  Widget build(BuildContext context) {
    final key = ValueKey(formGroup.value.hashCode);
    return ReactiveForm(key: key, formGroup: formGroup, child: child);
  }
}
