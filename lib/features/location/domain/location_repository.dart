import 'package:double_v_partners_app/features/location/domain/city.dart';
import 'package:double_v_partners_app/features/location/domain/country.dart';
import 'package:double_v_partners_app/features/location/domain/country_state.dart';

abstract class LocationRepository {
  Future<List<Country>> getCountries();
  Future<List<CountryState>> getStates(String countryId);
  Future<List<City>> getCities(String stateId);
}
