import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required int id,
    required String name,
    required String lastName,
    required String email,
    required DateTime birthDate,
    required List<UserLocation> locations,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
abstract class UserLocation with _$UserLocation {
  const factory UserLocation({
    required int id,
    required String address,
    required String city,
    required String state,
    String? zipCode,
    required String country,
  }) = _UserLocation;

  factory UserLocation.fromJson(Map<String, dynamic> json) =>
      _$UserLocationFromJson(json);

  factory UserLocation.fromCreateDto(
    CreateUserLocationDto createUserLocationDto,
    int id,
  ) => UserLocation(
    id: id,
    address: createUserLocationDto.address,
    city: createUserLocationDto.city,
    state: createUserLocationDto.state,
    zipCode: createUserLocationDto.zipCode,
    country: createUserLocationDto.country,
  );
}

@freezed
abstract class CreateUserDto with _$CreateUserDto {
  const factory CreateUserDto({
    required String name,
    required String lastName,
    required String email,
    // ignore: invalid_annotation_target
    @JsonKey(fromJson: _dateTimeFromJson) required DateTime birthDate,
    // ignore: invalid_annotation_target
    @JsonKey(includeToJson: false)
    @Default([])
    List<CreateUserLocationDto> locations,
  }) = _CreateUserDto;

  factory CreateUserDto.fromJson(Map<String, dynamic> json) =>
      _$CreateUserDtoFromJson(json);
}

@freezed
abstract class UpdateUserDto with _$UpdateUserDto {
  const factory UpdateUserDto({
    required int id,
    String? name,
    String? lastName,
    String? email,
    // ignore: invalid_annotation_target
    @JsonKey(fromJson: _dateTimeFromJson) DateTime? birthDate,
    @Default([]) List<UpdateUserLocationDto> locations,
  }) = _UpdateUserDto;

  factory UpdateUserDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserDtoFromJson(json);
}

DateTime _dateTimeFromJson(DateTime date) {
  return date;
}

@freezed
abstract class CreateUserLocationDto with _$CreateUserLocationDto {
  const factory CreateUserLocationDto({
    required String address,
    required String city,
    required String state,
    String? zipCode,
    required String country,
  }) = _CreateUserLocationDto;

  factory CreateUserLocationDto.fromJson(Map<String, dynamic> json) =>
      _$CreateUserLocationDtoFromJson(json);

  factory CreateUserLocationDto.fromLocation(UserLocation location) {
    return CreateUserLocationDto(
      address: location.address,
      city: location.city,
      state: location.state,
      zipCode: location.zipCode,
      country: location.country,
    );
  }
}

@freezed
abstract class UpdateUserLocationDto with _$UpdateUserLocationDto {
  const factory UpdateUserLocationDto({
    required int id,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? country,
  }) = _UpdateUserLocationDto;

  factory UpdateUserLocationDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserLocationDtoFromJson(json);
}

@freezed
abstract class UsersState with _$UsersState {
  const factory UsersState({
    required AsyncValue<List<User>> users,
    required List<int> loadingIds,
  }) = _UsersState;
}
