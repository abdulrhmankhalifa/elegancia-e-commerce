import 'package:elegancia/features/ecommerce/domain/entity/category.dart';
import 'package:elegancia/features/ecommerce/domain/entity/product.dart';

import '../../../network/utils/api_result.dart';

abstract class HomeRepository {
  Future<ApiResult<List<Category>>> getCategories();
  Future<ApiResult<List<Product>>> getProducts({String? categoryId});
}
