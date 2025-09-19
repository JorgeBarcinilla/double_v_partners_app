import 'package:double_v_partners_app/features/user/data/datasource/supabase_datasource.dart';
import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/features/user/domain/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final SupabaseUserDatasource ds;
  UserRepositoryImpl(this.ds);

  @override
  Future<User> create({required CreateUserDto newUser}) {
    return ds.create(newUser: newUser);
  }

  @override
  Future<void> delete(int id) {
    return ds.delete(id);
  }

  @override
  Future<User> getById(int id) {
    return ds.getById(id);
  }

  @override
  Future<List<User>> list() {
    return ds.list();
  }

  @override
  Future<User> update({required UpdateUserDto updatedUser}) {
    return ds.update(updateUser: updatedUser);
  }

  @override
  Future<void> addLocation(int userId, CreateUserLocationDto location) {
    return ds.addLocation(userId, location);
  }

  @override
  Future<List<UserLocation>> listLocations(int userId) {
    return ds.listLocations(userId);
  }

  @override
  Future<void> removeLocation(int locationId) {
    return ds.removeLocation(locationId);
  }

  @override
  Future<void> updateLocations(List<UpdateUserLocationDto> locations) {
    return ds.updateLocations(locations);
  }
}
