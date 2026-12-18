import 'package:dio/dio.dart';
import 'package:elegancia/features/network/api/api_services.dart';
import 'package:elegancia/features/network/models/response/ecommerce/categories/categories_response.dart';
import 'package:elegancia/features/network/models/response/ecommerce/products/products_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:elegancia/features/network/utils/dio_exception_handler.dart';
import 'package:injectable/injectable.dart';

import 'home_remote_data_source.dart';

@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final ApiServices _apiServices;
  HomeRemoteDataSourceImpl(this._apiServices);

  @override
  Future<ApiResult<CategoriesResponse>> getCategories() async {
    try {
      var result = await _apiServices.getCategories();
      return SuccessApiResult(data: result);
    } on DioException catch (e) {
      return dioExceptionHandler(e);
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }

  @override
  Future<ApiResult<ProductsResponse>> getProducts({String? categoryId}) async {
    try {
      var result = await _apiServices.getProducts(categoryId);
      return SuccessApiResult(data: result);
    } on DioException catch (e) {
      return dioExceptionHandler(e);
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }
}
