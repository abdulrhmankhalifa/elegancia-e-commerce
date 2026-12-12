import 'package:elegancia/features/ecommerce/domain/entity/sub_category.dart';

import '../../../network/utils/api_result.dart';

abstract class SubCategoryRepository {
  Future<ApiResult<List<SubCategory>>> getSubCategories(String categoryId);
}
