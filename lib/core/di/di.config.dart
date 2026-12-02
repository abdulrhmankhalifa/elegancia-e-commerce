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

import '../../features/auth/login/data/data_source/login_remote_data_source.dart'
    as _i520;
import '../../features/auth/login/data/data_source/login_remote_data_source_impl.dart'
    as _i1060;
import '../../features/auth/login/data/data_source/repository/login_repository_impl.dart'
    as _i823;
import '../../features/auth/login/domain/repository/login_repository.dart'
    as _i354;
import '../../features/auth/login/domain/usecase/login_usecase.dart' as _i817;
import '../../features/auth/login/ui/view_model/login_cubit.dart' as _i119;
import '../../features/network/api/api_services.dart' as _i392;
import '../shared_pref/shared_pref_utils.dart' as _i702;
import 'network_module.dart' as _i567;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.factory<_i361.Dio>(() => networkModule.dio);
    gh.singleton<_i702.SharedPrefUtils>(() => _i702.SharedPrefUtils());
    gh.factory<_i392.ApiServices>(() => _i392.ApiServices(gh<_i361.Dio>()));
    gh.factory<_i520.LoginRemoteDataSource>(
      () => _i1060.LoginRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i354.LoginRepository>(
      () => _i823.LoginRepositoryImpl(
        gh<_i520.LoginRemoteDataSource>(),
        gh<_i702.SharedPrefUtils>(),
      ),
    );
    gh.factory<_i817.LoginUsecase>(
      () => _i817.LoginUsecase(gh<_i354.LoginRepository>()),
    );
    gh.factory<_i119.LoginCubit>(
      () => _i119.LoginCubit(gh<_i817.LoginUsecase>()),
    );
    return this;
  }
}

class _$NetworkModule extends _i567.NetworkModule {}
