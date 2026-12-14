import 'package:elegancia/features/network/models/response/auth/auth_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';

import '../../../../network/models/request/sign_up_request.dart';

abstract class SignUpRepository {
  Future<ApiResult<AuthResponse>> signUp(SignUpRequest request);
}
