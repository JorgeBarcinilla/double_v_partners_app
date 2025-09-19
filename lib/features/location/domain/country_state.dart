import 'package:freezed_annotation/freezed_annotation.dart';

part 'country_state.freezed.dart';
part 'country_state.g.dart';

@freezed
abstract class CountryState with _$CountryState {
  const factory CountryState({
    required String id,
    required String countryId,
    required String name,
    String? code,
  }) = _CountryState;

  factory CountryState.fromJson(Map<String, dynamic> json) =>
      _$CountryStateFromJson(json);
}
