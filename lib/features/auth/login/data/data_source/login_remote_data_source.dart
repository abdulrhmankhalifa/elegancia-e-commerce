import 'package:elegancia/features/network/utils/api_result.dart';

import '../../../../network/models/request/login_request.dart';
import '../../../../network/models/response/auth/auth_response.dart';

abstract class LoginRemoteDataSource {
  Future<ApiResult<AuthResponse>> login(LoginRequest request);
}
