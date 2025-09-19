import 'package:double_v_partners_app/features/location/data/datasource/supabase_datasource.dart';
import 'package:double_v_partners_app/features/location/data/repository/location_repository_impl.dart';
import 'package:double_v_partners_app/features/location/domain/location_repository.dart';
import 'package:double_v_partners_app/features/user/data/datasource/supabase_datasource.dart';
import 'package:double_v_partners_app/features/user/data/repository/user_repository_impl.dart';
import 'package:double_v_partners_app/features/user/domain/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'providers.g.dart';

@riverpod
SupabaseUserDatasource userDatasource(Ref ref) => SupabaseUserDatasource();
@riverpod
UserRepository userRepository(Ref ref) =>
    UserRepositoryImpl(ref.watch(userDatasourceProvider));

@riverpod
SupabaseLocationDatasource locationDatasource(Ref ref) =>
    SupabaseLocationDatasource();
@riverpod
LocationRepository locationRepository(Ref ref) =>
    LocationRepositoryImpl(ref.watch(locationDatasourceProvider));
