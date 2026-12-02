import 'package:dio/dio.dart';
import 'package:elegancia/features/network/models/request/login_request.dart';
import 'package:elegancia/features/network/models/response/auth/login_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:injectable/injectable.dart';

import '../../../../network/api/api_services.dart';
import '../../../../network/utils/dio_exception_handler.dart';
import 'login_remote_data_source.dart';

@Injectable(as: LoginRemoteDataSource)
class LoginRemoteDataSourceImpl extends LoginRemoteDataSource {
  final ApiServices _apiServices;
  LoginRemoteDataSourceImpl(this._apiServices);
  @override
  Future<ApiResult<LoginResponse>> login(LoginRequest request) async {
    try {
      final response = await _apiServices.login(request);
      return SuccessApiResult(data: response);
    } on DioException catch (e) {
      return dioExceptionHandler(e);
    } catch (e) {
      return ErrorApiResult(error: ServerError());
    }
  }
}
