// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserLocationController)
const userLocationControllerProvider = UserLocationControllerProvider._();

final class UserLocationControllerProvider
    extends $NotifierProvider<UserLocationController, List<UserLocation>> {
  const UserLocationControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userLocationControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userLocationControllerHash();

  @$internal
  @override
  UserLocationController create() => UserLocationController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<UserLocation> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<UserLocation>>(value),
    );
  }
}

String _$userLocationControllerHash() =>
    r'ffe6988ae6f48bd4b9660b25e60bfc0253f66ccc';

abstract class _$UserLocationController extends $Notifier<List<UserLocation>> {
  List<UserLocation> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<UserLocation>, List<UserLocation>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<UserLocation>, List<UserLocation>>,
              List<UserLocation>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(UsersController)
const usersControllerProvider = UsersControllerProvider._();

final class UsersControllerProvider
    extends $NotifierProvider<UsersController, UsersState> {
  const UsersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersControllerHash();

  @$internal
  @override
  UsersController create() => UsersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UsersState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UsersState>(value),
    );
  }
}

String _$usersControllerHash() => r'7ed12203621bb17ae2d9eb712db2da2108038897';

abstract class _$UsersController extends $Notifier<UsersState> {
  UsersState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<UsersState, UsersState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UsersState, UsersState>,
              UsersState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(users)
const usersProvider = UsersProvider._();

final class UsersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<User>>,
          List<User>,
          FutureOr<List<User>>
        >
    with $FutureModifier<List<User>>, $FutureProvider<List<User>> {
  const UsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersHash();

  @$internal
  @override
  $FutureProviderElement<List<User>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<User>> create(Ref ref) {
    return users(ref);
  }
}

String _$usersHash() => r'15164e2f09ce5b4935411bffc74b07cdf43e6d5c';
