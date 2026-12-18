import 'package:elegancia/features/ecommerce/domain/entity/category.dart';
import 'package:elegancia/features/ecommerce/domain/entity/product.dart';
import 'package:elegancia/features/ecommerce/domain/repository/home_repository.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:injectable/injectable.dart';

import '../mapper/category_mapper.dart';
import '../mapper/product_mapper.dart';
import 'data_sources/home_remote_data_source/home_remote_data_source.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDataSource _homeRemoteDataSource;
  final CategoryMapper _categoryMapper;
  final ProductMapper _productMapper;
  HomeRepositoryImpl(
    this._homeRemoteDataSource,
    this._categoryMapper,
    this._productMapper,
  );

  @override
  Future<ApiResult<List<Category>>> getCategories() async {
    try {
      var response = await _homeRemoteDataSource.getCategories();
      return SuccessApiResult(
        data: _categoryMapper.toEntityList(response.getData()?.data),
      );
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }

  @override
  Future<ApiResult<List<Product>>> getProducts({String? categoryId}) async {
    try {
      var response = await _homeRemoteDataSource.getProducts(
        categoryId: categoryId,
      );
      return SuccessApiResult(
        data: _productMapper.toEntityList(response.getData()?.products),
      );
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }
}
