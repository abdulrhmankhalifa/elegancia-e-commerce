import 'package:dio/dio.dart';
import 'package:elegancia/features/network/models/request/sign_up_request.dart';
import 'package:elegancia/features/network/models/response/auth/auth_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:injectable/injectable.dart';

import '../../../../network/api/api_services.dart';
import '../../../../network/utils/dio_exception_handler.dart';
import 'sign_up_remote_data_source.dart';

@Injectable(as: SignUpRemoteDataSource)
class SignUpRemoteDataSourceImpl extends SignUpRemoteDataSource {
  final ApiServices _apiServices;
  SignUpRemoteDataSourceImpl(this._apiServices);
  @override
  Future<ApiResult<AuthResponse>> signUp(SignUpRequest request) async {
    try {
      final response = await _apiServices.signUp(request);
      return SuccessApiResult(data: response);
    } on DioException catch (e) {
      return dioExceptionHandler(e);
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }
}
