import 'package:dio/dio.dart';
import 'package:elegancia/features/ecommerce/data/repository/data_sources/sub_category_remote_data_source/sub_category_remote_data_source.dart';
import 'package:injectable/injectable.dart';

import '../../../../../network/api/api_services.dart';
import '../../../../../network/models/response/ecommerce/categories/categories_response.dart';
import '../../../../../network/utils/api_result.dart';
import '../../../../../network/utils/dio_exception_handler.dart';

@Injectable(as: SubCategoryRemoteDataSource)
class SubCategoryRemoteDataSourceImpl extends SubCategoryRemoteDataSource {
  final ApiServices _apiServices;
  SubCategoryRemoteDataSourceImpl(this._apiServices);
  @override
  Future<ApiResult<CategoriesResponse>> getSubCategories(
    String categoryId,
  ) async {
    try {
      var result = await _apiServices.getSubCategories(categoryId);
      return SuccessApiResult(data: result);
    } on DioException catch (e) {
      return dioExceptionHandler(e);
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }
}
