import 'package:elegancia/features/ecommerce/data/mapper/sub_category_mapper.dart';
import 'package:elegancia/features/ecommerce/domain/entity/sub_category.dart';
import 'package:injectable/injectable.dart';

import '../../../network/utils/api_result.dart';
import '../../domain/repository/sub_category_repository.dart';
import 'data_sources/sub_category_remote_data_source/sub_category_remote_data_source.dart';

@Injectable(as: SubCategoryRepository)
class SubCategoryRepositoryImpl extends SubCategoryRepository {
  final SubCategoryRemoteDataSource _subCategoryRemoteDataSource;
  final SubCategoryMapper _subCategoryMapper;
  SubCategoryRepositoryImpl(
    this._subCategoryRemoteDataSource,
    this._subCategoryMapper,
  );
  @override
  Future<ApiResult<List<SubCategory>>> getSubCategories(
    String categoryId,
  ) async {
    try {
      var response = await _subCategoryRemoteDataSource.getSubCategories(
        categoryId,
      );
      return SuccessApiResult(
        data: _subCategoryMapper.toEntityList(response.getData()?.data),
      );
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }
}
