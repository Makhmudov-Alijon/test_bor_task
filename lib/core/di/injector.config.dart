// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/repositories/auth_repository.dart' as _i573;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../hosts/endpoints.dart' as _i137;
import '../storage/storage_service.dart' as _i865;
import 'modules/network_module.dart' as _i851;
import 'modules/shared_preferences_module.dart' as _i813;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> initialize({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPreferencesModule = _$SharedPreferencesModule();
    final networkModule = _$NetworkModule();
    gh.factory<_i137.Endpoints>(() => _i137.Endpoints());
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => sharedPreferencesModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i865.StorageService>(
      () => _i865.StorageService(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.buildClient(gh<_i137.Endpoints>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.buildPublicClient(gh<_i137.Endpoints>()),
      instanceName: 'public_client',
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i573.AuthRepositoryImpl(
        client: gh<_i361.Dio>(),
        endpoints: gh<_i137.Endpoints>(),
        publicClient: gh<_i361.Dio>(instanceName: 'public_client'),
      ),
    );
    return this;
  }
}

class _$SharedPreferencesModule extends _i813.SharedPreferencesModule {}

class _$NetworkModule extends _i851.NetworkModule {}
