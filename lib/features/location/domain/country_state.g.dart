// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CountryState _$CountryStateFromJson(Map<String, dynamic> json) =>
    _CountryState(
      id: json['id'] as String,
      countryId: json['countryId'] as String,
      name: json['name'] as String,
      code: json['code'] as String?,
    );

Map<String, dynamic> _$CountryStateToJson(_CountryState instance) =>
    <String, dynamic>{
      'id': instance.id,
      'countryId': instance.countryId,
      'name': instance.name,
      'code': instance.code,
    };
