import 'package:double_v_partners_app/di/providers.dart';
import 'package:double_v_partners_app/features/location/domain/city.dart';
import 'package:double_v_partners_app/features/location/domain/country.dart';
import 'package:double_v_partners_app/features/location/domain/country_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

@riverpod
Future<List<Country>> countries(Ref ref) {
  return ref.watch(locationRepositoryProvider).getCountries();
}

@riverpod
Future<List<CountryState>> states(Ref ref, String countryId) {
  return ref.watch(locationRepositoryProvider).getStates(countryId);
}

@riverpod
Future<List<City>> cities(Ref ref, String stateId) {
  return ref.watch(locationRepositoryProvider).getCities(stateId);
}
