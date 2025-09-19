import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ReactiveHiddenFieldWidget<T> extends ReactiveFormField<T, T> {
  @override
  ReactiveHiddenFieldWidget({super.key, required String formControlName})
      : super(
            formControlName: formControlName,
            builder: (field) {
              return SizedBox.shrink();
            });
}
