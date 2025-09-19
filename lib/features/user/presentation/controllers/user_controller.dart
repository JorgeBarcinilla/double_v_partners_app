import 'package:double_v_partners_app/di/providers.dart';
import 'package:double_v_partners_app/features/user/domain/user.dart';
import 'package:double_v_partners_app/shared/widgets/snackbar/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_controller.g.dart';

@riverpod
class UserLocationController extends _$UserLocationController {
  @override
  List<UserLocation> build() {
    return [];
  }

  void addLocation(CreateUserLocationDto location) async {
    state = [...state, UserLocation.fromCreateDto(location, state.length + 1)];
  }

  void removeLocation(int index) {
    final updatedLocations = List<UserLocation>.from(state);
    updatedLocations.removeAt(index);
    state = updatedLocations;
  }

  List<CreateUserLocationDto> asCreateDto() {
    return state.map((loc) => CreateUserLocationDto.fromLocation(loc)).toList();
  }

  void clear() {
    state = [];
  }
}

@riverpod
class UsersController extends _$UsersController {
  @override
  UsersState build() {
    return UsersState(users: ref.watch(usersProvider), loadingIds: []);
  }

  Future<void> createUser(CreateUserDto createUserDto) async {
    final repo = ref.read(userRepositoryProvider);
    final next = await AsyncValue.guard(() async {
      await repo.create(newUser: createUserDto);
      return repo.list();
    });
    if (!ref.mounted) return;
    state = state.copyWith(users: next);
  }

  Future<void> deleteUser(int id) async {
    final repo = ref.read(userRepositoryProvider);
    state = state.copyWith(loadingIds: [...state.loadingIds, id]);
    final next =
        await AsyncValue.guard(() async {
          await repo.delete(id);
          return repo.list();
        }).catchError((_) {
          showCustomSnackBar(
            label: 'Error al eliminar el usuario',
            backgroundColor: Colors.red,
          );
          return state.users;
        });
    showCustomSnackBar(label: 'Usuario eliminado');
    if (!ref.mounted) return;
    state = state.copyWith(
      users: next,
      loadingIds: [...state.loadingIds.where((loadingId) => loadingId != id)],
    );
  }

  Future<void> updateUser(UpdateUserDto updateUserDto) async {
    final repo = ref.read(userRepositoryProvider);
    state = state.copyWith(loadingIds: [...state.loadingIds, updateUserDto.id]);
    final next =
        await AsyncValue.guard(() async {
          await repo.update(updatedUser: updateUserDto);
          return repo.list();
        }).catchError((_) {
          return state.users;
        });
    if (!ref.mounted) return;
    state = state.copyWith(
      users: next,
      loadingIds: [
        ...state.loadingIds.where((loadingId) => loadingId != updateUserDto.id),
      ],
    );
  }

  Future<void> refresh() async {
    final repo = ref.read(userRepositoryProvider);
    final next = await AsyncValue.guard(() => repo.list());
    if (!ref.mounted) return;
    state = state.copyWith(users: next, loadingIds: []);
  }
}

@riverpod
Future<List<User>> users(Ref ref) {
  return ref.watch(userRepositoryProvider).list();
}
