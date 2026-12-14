import 'package:elegancia/features/network/models/response/auth/auth_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';

import '../../../../network/models/request/login_request.dart';

abstract class LoginRepository {
  Future<ApiResult<AuthResponse>> login(LoginRequest request);
}
