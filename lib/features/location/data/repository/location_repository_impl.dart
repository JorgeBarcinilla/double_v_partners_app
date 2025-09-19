import 'package:double_v_partners_app/features/location/data/datasource/supabase_datasource.dart';
import 'package:double_v_partners_app/features/location/domain/city.dart';
import 'package:double_v_partners_app/features/location/domain/country.dart';
import 'package:double_v_partners_app/features/location/domain/country_state.dart';
import 'package:double_v_partners_app/features/location/domain/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository {
  final SupabaseLocationDatasource ds;
  LocationRepositoryImpl(this.ds);

  @override
  Future<List<Country>> getCountries() {
    return ds.getCountries();
  }

  @override
  Future<List<CountryState>> getStates(String countryId) {
    return ds.getStates(countryId);
  }

  @override
  Future<List<City>> getCities(String stateId) {
    return ds.getCities(stateId);
  }
}
