import '../../../../../network/models/response/ecommerce/categories/categories_response.dart';
import '../../../../../network/utils/api_result.dart';

abstract class SubCategoryRemoteDataSource {
  Future<ApiResult<CategoriesResponse>> getSubCategories(String categoryId);
}
