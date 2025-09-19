// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  lastName: json['lastName'] as String,
  email: json['email'] as String,
  birthDate: DateTime.parse(json['birthDate'] as String),
  locations: (json['locations'] as List<dynamic>)
      .map((e) => UserLocation.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'lastName': instance.lastName,
  'email': instance.email,
  'birthDate': instance.birthDate.toIso8601String(),
  'locations': instance.locations,
};

_UserLocation _$UserLocationFromJson(Map<String, dynamic> json) =>
    _UserLocation(
      id: (json['id'] as num).toInt(),
      address: json['address'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      zipCode: json['zipCode'] as String?,
      country: json['country'] as String,
    );

Map<String, dynamic> _$UserLocationToJson(_UserLocation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'address': instance.address,
      'city': instance.city,
      'state': instance.state,
      'zipCode': instance.zipCode,
      'country': instance.country,
    };

_CreateUserDto _$CreateUserDtoFromJson(Map<String, dynamic> json) =>
    _CreateUserDto(
      name: json['name'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      birthDate: _dateTimeFromJson(json['birthDate'] as DateTime),
      locations:
          (json['locations'] as List<dynamic>?)
              ?.map(
                (e) =>
                    CreateUserLocationDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$CreateUserDtoToJson(_CreateUserDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'lastName': instance.lastName,
      'email': instance.email,
      'birthDate': instance.birthDate.toIso8601String(),
    };

_UpdateUserDto _$UpdateUserDtoFromJson(Map<String, dynamic> json) =>
    _UpdateUserDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      birthDate: _dateTimeFromJson(json['birthDate'] as DateTime),
      locations:
          (json['locations'] as List<dynamic>?)
              ?.map(
                (e) =>
                    UpdateUserLocationDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$UpdateUserDtoToJson(_UpdateUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'lastName': instance.lastName,
      'email': instance.email,
      'birthDate': instance.birthDate?.toIso8601String(),
      'locations': instance.locations,
    };

_CreateUserLocationDto _$CreateUserLocationDtoFromJson(
  Map<String, dynamic> json,
) => _CreateUserLocationDto(
  address: json['address'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  zipCode: json['zipCode'] as String?,
  country: json['country'] as String,
);

Map<String, dynamic> _$CreateUserLocationDtoToJson(
  _CreateUserLocationDto instance,
) => <String, dynamic>{
  'address': instance.address,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
  'country': instance.country,
};

_UpdateUserLocationDto _$UpdateUserLocationDtoFromJson(
  Map<String, dynamic> json,
) => _UpdateUserLocationDto(
  id: (json['id'] as num).toInt(),
  address: json['address'] as String?,
  city: json['city'] as String?,
  state: json['state'] as String?,
  zipCode: json['zipCode'] as String?,
  country: json['country'] as String?,
);

Map<String, dynamic> _$UpdateUserLocationDtoToJson(
  _UpdateUserLocationDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'address': instance.address,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
  'country': instance.country,
};
