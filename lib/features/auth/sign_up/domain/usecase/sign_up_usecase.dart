import 'package:elegancia/features/network/models/response/auth/auth_response.dart';
import 'package:injectable/injectable.dart';

import '../../../../network/models/request/sign_up_request.dart';
import '../../../../network/utils/api_result.dart';
import '../repository/sign_up_repository.dart';

@injectable
class SignUpUsecase {
  final SignUpRepository _signUpRepository;
  SignUpUsecase(this._signUpRepository);

  Future<ApiResult<AuthResponse>> signUp(SignUpRequest request) =>
      _signUpRepository.signUp(request);
}
