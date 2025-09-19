import 'package:double_v_partners_app/features/location/domain/city.dart';
import 'package:double_v_partners_app/features/location/domain/country.dart';
import 'package:double_v_partners_app/features/location/domain/country_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseLocationDatasource {
  SupabaseClient get _client => Supabase.instance.client;

  static const countryTable = 'country';
  static const stateTable = 'state';
  static const cityTable = 'city';

  Future<List<Country>> getCountries() async {
    final data = await _client.from(countryTable).select().order('name');
    return data.map((e) => Country.fromJson(e)).toList();
  }

  Future<List<CountryState>> getStates(String countryId) async {
    final data = await _client
        .from(stateTable)
        .select()
        .eq('countryId', countryId)
        .order('name');
    return data.map((e) => CountryState.fromJson(e)).toList();
  }

  Future<List<City>> getCities(String stateId) async {
    final data = await _client
        .from(cityTable)
        .select()
        .eq('stateId', stateId)
        .order('name');
    return data.map((e) => City.fromJson(e)).toList();
  }
}
