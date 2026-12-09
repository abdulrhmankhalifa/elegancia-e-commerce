import 'package:elegancia/features/network/utils/api_result.dart';

import '../../../../network/models/request/login_request.dart';

abstract class LoginRepository {
  Future<ApiResult<void>> login(LoginRequest request);
}
