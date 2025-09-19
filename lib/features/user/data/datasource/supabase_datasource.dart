import 'dart:async';

import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class SupabaseUserDatasource {
  supabase.SupabaseClient get _client => supabase.Supabase.instance.client;

  static const table = 'user';
  static const locationTable = 'user_location';
  static const fkKey = 'userId';

  Future<User> create({required CreateUserDto newUser}) async {
    final res = await _client
        .rpc(
          'create_user_with_locations',
          params: {
            'p_user': newUser.toJson(), // user sin locations
            'p_locations': newUser.locations
                .map((l) => l.toJson())
                .toList(), // array de locations
          },
        )
        .single();

    return User.fromJson(res);
  }

  Future<User> getById(int id) async {
    final res = await _client
        .from(table)
        .select('*, locations:$locationTable!$fkKey(*)')
        .eq('id', id)
        .single();
    return User.fromJson(res);
  }

  Future<List<User>> list() async {
    return _client.from(table).select('*, locations:$locationTable(*)').then((
      data,
    ) {
      return (data as List).map((e) => User.fromJson(e)).toList();
    });
  }

  Future<User> update({required UpdateUserDto updateUser}) async {
    final res = await _client
        .from(table)
        .update(updateUser.toJson())
        .eq('id', updateUser.id)
        .select('*, locations:$locationTable!$fkKey(*)')
        .single();
    return User.fromJson(res);
  }

  Future<void> delete(int id) async {
    await _client.from(table).delete().eq('id', id);
  }

  // Locations

  Future<UserLocation> addLocation(
    int userId,
    CreateUserLocationDto location,
  ) async {
    final res = await _client
        .from(locationTable)
        .insert(location.toJson())
        .select()
        .single();
    return UserLocation.fromJson(res);
  }

  Future<List<UserLocation>> addLocations(
    int userId,
    List<CreateUserLocationDto> locations,
  ) async {
    if (locations.isEmpty) return [];

    final rows = locations.map((loc) => loc.toJson()).toList();
    final data = await _client.from(locationTable).insert(rows).select();
    return (data as List).map((e) => UserLocation.fromJson(e)).toList();
  }

  Future<void> removeLocation(int locationId) async {
    await _client.from(locationTable).delete().eq('id', locationId);
  }

  Future<List<UserLocation>> listLocations(int userId) async {
    final data = await _client
        .from(locationTable)
        .select()
        .eq('userId', userId)
        .order('created_at', ascending: false);

    return (data as List).map((e) => UserLocation.fromJson(e)).toList();
  }

  Future<List<UserLocation>> updateLocations(
    List<UpdateUserLocationDto> locations,
  ) async {
    final rows = locations.map((loc) => loc.toJson()).toList();
    final data = await _client
        .from(locationTable)
        .upsert(rows, onConflict: 'id')
        .select();
    return (data as List).map((e) => UserLocation.fromJson(e)).toList();
  }
}

/*import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class SupabaseUserDatasource {
  supabase.SupabaseClient get _client => supabase.Supabase.instance.client;
  static const table = 'user';
  static const locationTable = 'user_location';

  Future<User> create({required CreateUserDto newUser}) async {
    final res = await _client
        .from(table)
        .insert(newUser.toJson())
        .select('*, $locationTable(*)')
        .single();
    return User.fromJson(res);
  }

  Future<User> getById(int id) async {
    final res = await _client
        .from(table)
        .select('*, $locationTable(*)')
        .eq('id', id)
        .single();
    return User.fromJson(res);
  }

  Future<List<User>> list() async {
    final query = _client
        .from(table)
        .select('*, $locationTable(*)')
        .order('created_at', ascending: false);
    final data = await query;
    return data.map((e) => User.fromJson(e)).toList();
  }

  Future<User> update({required UpdateUserDto updateUser}) async {
    final res = await _client
        .from(table)
        .update(updateUser.toJson())
        .eq('id', updateUser.id)
        .select('*, $locationTable(*)')
        .single();
    return User.fromJson(res);
  }

  Future<void> delete(int id) async {
    await _client.from(table).delete().eq('id', id);
  }

  // Locations
  Future<UserLocation> addLocation(
    int userId,
    CreateUserLocationDto location,
  ) async {
    final res = await _client.from(locationTable).insert({
      ...location.toJson(),
      'userId': userId,
    }).single();
    return UserLocation.fromJson(res);
  }

  Future<void> removeLocation(int locationId) async {
    await _client.from(locationTable).delete().eq('id', locationId);
  }

  Future<List<UserLocation>> listLocations(int userId) async {
    final data = await _client
        .from(locationTable)
        .select()
        .eq('userId', userId);
    return data.map((e) => UserLocation.fromJson(e)).toList();
  }

  Future<List<UserLocation>> updateLocations(
    List<UpdateUserLocationDto> locations,
  ) async {
    final updates = locations.map((loc) async {
      final data = await _client
          .from(locationTable)
          .update(loc.toJson())
          .eq('id', loc.id)
          .single();
      return UserLocation.fromJson(data);
    });
    return await Future.wait(updates);
  }
}
*/
