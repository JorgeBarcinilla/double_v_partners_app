// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userDatasource)
const userDatasourceProvider = UserDatasourceProvider._();

final class UserDatasourceProvider
    extends
        $FunctionalProvider<
          SupabaseUserDatasource,
          SupabaseUserDatasource,
          SupabaseUserDatasource
        >
    with $Provider<SupabaseUserDatasource> {
  const UserDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userDatasourceHash();

  @$internal
  @override
  $ProviderElement<SupabaseUserDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SupabaseUserDatasource create(Ref ref) {
    return userDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SupabaseUserDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SupabaseUserDatasource>(value),
    );
  }
}

String _$userDatasourceHash() => r'f2921655e9fa46f694139dc8d6a8bdaf9dacb0f0';

@ProviderFor(userRepository)
const userRepositoryProvider = UserRepositoryProvider._();

final class UserRepositoryProvider
    extends $FunctionalProvider<UserRepository, UserRepository, UserRepository>
    with $Provider<UserRepository> {
  const UserRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userRepositoryHash();

  @$internal
  @override
  $ProviderElement<UserRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserRepository create(Ref ref) {
    return userRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRepository>(value),
    );
  }
}

String _$userRepositoryHash() => r'f83b14e7b359d7d7999b6bd0ae8344661843b90e';

@ProviderFor(locationDatasource)
const locationDatasourceProvider = LocationDatasourceProvider._();

final class LocationDatasourceProvider
    extends
        $FunctionalProvider<
          SupabaseLocationDatasource,
          SupabaseLocationDatasource,
          SupabaseLocationDatasource
        >
    with $Provider<SupabaseLocationDatasource> {
  const LocationDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationDatasourceHash();

  @$internal
  @override
  $ProviderElement<SupabaseLocationDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SupabaseLocationDatasource create(Ref ref) {
    return locationDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SupabaseLocationDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SupabaseLocationDatasource>(value),
    );
  }
}

String _$locationDatasourceHash() =>
    r'225b8b7aef041da963c32e9bec0b04792fe2deaa';

@ProviderFor(locationRepository)
const locationRepositoryProvider = LocationRepositoryProvider._();

final class LocationRepositoryProvider
    extends
        $FunctionalProvider<
          LocationRepository,
          LocationRepository,
          LocationRepository
        >
    with $Provider<LocationRepository> {
  const LocationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationRepositoryHash();

  @$internal
  @override
  $ProviderElement<LocationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocationRepository create(Ref ref) {
    return locationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocationRepository>(value),
    );
  }
}

String _$locationRepositoryHash() =>
    r'5399e6697fb4f0935b77745ed8b9e306943abe48';
