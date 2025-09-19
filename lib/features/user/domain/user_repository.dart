import 'package:double_v_partners_app/features/user/domain/user.dart';

abstract class UserRepository {
  Future<User> create({required CreateUserDto newUser});
  Future<User> getById(int id);
  Future<List<User>> list();
  Future<User> update({required UpdateUserDto updatedUser});
  Future<void> delete(int id);

  //Locations
  Future<void> addLocation(int userId, CreateUserLocationDto location);
  Future<void> removeLocation(int locationId);
  Future<List<UserLocation>> listLocations(int userId);
  Future<void> updateLocations(List<UpdateUserLocationDto> locations);
}
