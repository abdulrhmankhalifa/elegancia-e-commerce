import 'package:elegancia/features/ecommerce/domain/repository/sub_category_repository.dart';
import 'package:injectable/injectable.dart';

import '../../../network/utils/api_result.dart';
import '../entity/sub_category.dart';

@injectable
class GetSubCategoryUsecase {
  final SubCategoryRepository _subCategoryRepository;
  GetSubCategoryUsecase(this._subCategoryRepository);

  Future<ApiResult<List<SubCategory>>> getSubCategories(String categoryId) =>
      _subCategoryRepository.getSubCategories(categoryId);
}
