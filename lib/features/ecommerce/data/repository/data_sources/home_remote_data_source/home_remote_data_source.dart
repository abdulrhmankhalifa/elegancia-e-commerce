import 'package:elegancia/features/network/models/response/ecommerce/categories/categories_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';

import '../../../../../network/models/response/ecommerce/products/products_response.dart';

abstract class HomeRemoteDataSource {
  Future<ApiResult<CategoriesResponse>> getCategories();
  Future<ApiResult<ProductsResponse>> getProducts({String? categoryId});
}
