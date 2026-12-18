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
import '../../features/auth/login/domain/usecase/login_usecase.dart' as _i818;
import '../../features/auth/login/ui/view_model/login_cubit.dart' as _i119;
import '../../features/auth/sign_up/data/data_source/repository/sign_up_repository_impl.dart'
    as _i790;
import '../../features/auth/sign_up/data/data_source/sign_up_remote_data_source.dart'
    as _i28;
import '../../features/auth/sign_up/data/data_source/sign_up_remote_data_source_imp.dart'
    as _i503;
import '../../features/auth/sign_up/domain/repository/sign_up_repository.dart'
    as _i988;
import '../../features/auth/sign_up/domain/usecase/sign_up_usecase.dart'
    as _i775;
import '../../features/auth/sign_up/ui/view_model/sign_up_cubit.dart' as _i435;
import '../../features/cart/data/mapper/cart_mapper.dart' as _i817;
import '../../features/cart/data/repository/cart_repository_impl.dart'
    as _i1063;
import '../../features/cart/data/repository/data_sources/cart_remote_data_source.dart'
    as _i369;
import '../../features/cart/data/repository/data_sources/cart_remote_data_source_impl.dart'
    as _i532;
import '../../features/cart/domain/repository/cart_repository.dart' as _i26;
import '../../features/cart/domain/usecases/add_product_to_cart_usecase.dart'
    as _i598;
import '../../features/cart/domain/usecases/get_cart_usecase.dart' as _i179;
import '../../features/cart/domain/usecases/remove_product_to_cart_usecase.dart'
    as _i938;
import '../../features/cart/domain/usecases/update_cart_qty_usecase.dart'
    as _i380;
import '../../features/cart/ui/view_model/cart_cubit.dart' as _i1070;
import '../../features/ecommerce/data/mapper/category_mapper.dart' as _i88;
import '../../features/ecommerce/data/mapper/product_mapper.dart' as _i362;
import '../../features/ecommerce/data/mapper/sub_category_mapper.dart' as _i363;
import '../../features/ecommerce/data/repository/data_sources/home_remote_data_source/home_remote_data_source.dart'
    as _i481;
import '../../features/ecommerce/data/repository/data_sources/home_remote_data_source/home_remote_data_source_impl.dart'
    as _i610;
import '../../features/ecommerce/data/repository/data_sources/sub_category_remote_data_source/sub_category_remote_data_source.dart'
    as _i541;
import '../../features/ecommerce/data/repository/data_sources/sub_category_remote_data_source/sub_category_remote_data_source_impl.dart'
    as _i539;
import '../../features/ecommerce/data/repository/home_repository_impl.dart'
    as _i188;
import '../../features/ecommerce/data/repository/sub_category_repository_impl.dart'
    as _i804;
import '../../features/ecommerce/domain/repository/home_repository.dart'
    as _i99;
import '../../features/ecommerce/domain/repository/sub_category_repository.dart'
    as _i158;
import '../../features/ecommerce/domain/usecases/get_categories_usecase.dart'
    as _i1059;
import '../../features/ecommerce/domain/usecases/get_products_usecase.dart'
    as _i176;
import '../../features/ecommerce/domain/usecases/get_sub_category_usecase.dart'
    as _i303;
import '../../features/ecommerce/ui/sub_category/ui/view_model/sub_category_cubit.dart'
    as _i831;
import '../../features/ecommerce/ui/tabs/categories/ui/view_model/category_cubit.dart'
    as _i114;
import '../../features/ecommerce/ui/tabs/home/ui/view_model/home_cubit.dart'
    as _i82;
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
    gh.factory<_i88.CategoryMapper>(() => _i88.CategoryMapper());
    gh.factory<_i362.ProductMapper>(() => _i362.ProductMapper());
    gh.factory<_i363.SubCategoryMapper>(() => _i363.SubCategoryMapper());
    gh.singleton<_i702.SharedPrefUtils>(() => _i702.SharedPrefUtils());
    gh.factory<_i392.ApiServices>(() => _i392.ApiServices(gh<_i361.Dio>()));
    gh.factory<_i481.HomeRemoteDataSource>(
      () => _i610.HomeRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i28.SignUpRemoteDataSource>(
      () => _i503.SignUpRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i99.HomeRepository>(
      () => _i188.HomeRepositoryImpl(
        gh<_i481.HomeRemoteDataSource>(),
        gh<_i88.CategoryMapper>(),
        gh<_i362.ProductMapper>(),
      ),
    );
    gh.factory<_i817.CartMapper>(
      () => _i817.CartMapper(gh<_i362.ProductMapper>()),
    );
    gh.factory<_i1059.GetCategoriesUsecase>(
      () => _i1059.GetCategoriesUsecase(gh<_i99.HomeRepository>()),
    );
    gh.factory<_i176.GetProductsUsecase>(
      () => _i176.GetProductsUsecase(gh<_i99.HomeRepository>()),
    );
    gh.factory<_i369.CartRemoteDataSource>(
      () => _i532.CartRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i82.HomeCubit>(
      () => _i82.HomeCubit(
        gh<_i1059.GetCategoriesUsecase>(),
        gh<_i176.GetProductsUsecase>(),
      ),
    );
    gh.factory<_i988.SignUpRepository>(
      () => _i790.SignUpRepositoryImpl(
        gh<_i28.SignUpRemoteDataSource>(),
        gh<_i702.SharedPrefUtils>(),
      ),
    );
    gh.factory<_i520.LoginRemoteDataSource>(
      () => _i1060.LoginRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i775.SignUpUsecase>(
      () => _i775.SignUpUsecase(gh<_i988.SignUpRepository>()),
    );
    gh.factory<_i354.LoginRepository>(
      () => _i823.LoginRepositoryImpl(
        gh<_i520.LoginRemoteDataSource>(),
        gh<_i702.SharedPrefUtils>(),
      ),
    );
    gh.factory<_i541.SubCategoryRemoteDataSource>(
      () => _i539.SubCategoryRemoteDataSourceImpl(gh<_i392.ApiServices>()),
    );
    gh.factory<_i114.CategoryCubit>(
      () => _i114.CategoryCubit(gh<_i1059.GetCategoriesUsecase>()),
    );
    gh.factory<_i158.SubCategoryRepository>(
      () => _i804.SubCategoryRepositoryImpl(
        gh<_i541.SubCategoryRemoteDataSource>(),
        gh<_i363.SubCategoryMapper>(),
      ),
    );
    gh.factory<_i435.SignUpCubit>(
      () => _i435.SignUpCubit(gh<_i775.SignUpUsecase>()),
    );
    gh.factory<_i26.CartRepository>(
      () => _i1063.CartRepositoryImpl(
        gh<_i369.CartRemoteDataSource>(),
        gh<_i817.CartMapper>(),
      ),
    );
    gh.factory<_i303.GetSubCategoryUsecase>(
      () => _i303.GetSubCategoryUsecase(gh<_i158.SubCategoryRepository>()),
    );
    gh.factory<_i818.LoginUsecase>(
      () => _i818.LoginUsecase(gh<_i354.LoginRepository>()),
    );
    gh.factory<_i831.SubCategoryCubit>(
      () => _i831.SubCategoryCubit(gh<_i303.GetSubCategoryUsecase>()),
    );
    gh.factory<_i598.AddProductToCartUsecase>(
      () => _i598.AddProductToCartUsecase(gh<_i26.CartRepository>()),
    );
    gh.factory<_i179.GetCartUsecase>(
      () => _i179.GetCartUsecase(gh<_i26.CartRepository>()),
    );
    gh.factory<_i938.RemoveProductFromCartUsecase>(
      () => _i938.RemoveProductFromCartUsecase(gh<_i26.CartRepository>()),
    );
    gh.factory<_i380.UpdateCartQtyUsecase>(
      () => _i380.UpdateCartQtyUsecase(gh<_i26.CartRepository>()),
    );
    gh.factory<_i119.LoginCubit>(
      () => _i119.LoginCubit(gh<_i818.LoginUsecase>()),
    );
    gh.singleton<_i1070.CartCubit>(
      () => _i1070.CartCubit(
        gh<_i598.AddProductToCartUsecase>(),
        gh<_i179.GetCartUsecase>(),
        gh<_i938.RemoveProductFromCartUsecase>(),
        gh<_i380.UpdateCartQtyUsecase>(),
      ),
    );
    return this;
  }
}

class _$NetworkModule extends _i567.NetworkModule {}
