import 'package:elegancia/features/auth/login/domain/repository/login_repository.dart';
import 'package:elegancia/features/network/models/response/auth/auth_response.dart';
import 'package:injectable/injectable.dart';

import '../../../../network/models/request/login_request.dart';
import '../../../../network/utils/api_result.dart';

@injectable
class LoginUsecase {
  final LoginRepository _loginRepository;
  LoginUsecase(this._loginRepository);

  Future<ApiResult<AuthResponse>> login(LoginRequest request) =>
      _loginRepository.login(request);
}
