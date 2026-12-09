import 'package:elegancia/features/network/utils/api_result.dart';

import '../../../../network/models/request/sign_up_request.dart';
import '../../../../network/models/response/auth/auth_response.dart';

abstract class SignUpRemoteDataSource {
  Future<ApiResult<AuthResponse>> signUp(SignUpRequest request);
}
