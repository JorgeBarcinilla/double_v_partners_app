// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CustomFormController)
const customFormControllerProvider = CustomFormControllerFamily._();

final class CustomFormControllerProvider
    extends $NotifierProvider<CustomFormController, CustomFormState> {
  const CustomFormControllerProvider._({
    required CustomFormControllerFamily super.from,
    required List<List<CustomFormField<dynamic>>> super.argument,
  }) : super(
         retry: null,
         name: r'customFormControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customFormControllerHash();

  @override
  String toString() {
    return r'customFormControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CustomFormController create() => CustomFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomFormState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CustomFormControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customFormControllerHash() =>
    r'399589ef923ed282601e2f358362b5416093455e';

final class CustomFormControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CustomFormController,
          CustomFormState,
          CustomFormState,
          CustomFormState,
          List<List<CustomFormField<dynamic>>>
        > {
  const CustomFormControllerFamily._()
    : super(
        retry: null,
        name: r'customFormControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CustomFormControllerProvider call(
    List<List<CustomFormField<dynamic>>> fields,
  ) => CustomFormControllerProvider._(argument: fields, from: this);

  @override
  String toString() => r'customFormControllerProvider';
}

abstract class _$CustomFormController extends $Notifier<CustomFormState> {
  late final _$args = ref.$arg as List<List<CustomFormField<dynamic>>>;
  List<List<CustomFormField<dynamic>>> get fields => _$args;

  CustomFormState build(List<List<CustomFormField<dynamic>>> fields);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<CustomFormState, CustomFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CustomFormState, CustomFormState>,
              CustomFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
