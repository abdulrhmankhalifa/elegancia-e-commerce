import 'package:elegancia/core/shared_pref/shared_pref_utils.dart';
import 'package:elegancia/features/network/models/request/login_request.dart';
import 'package:elegancia/features/network/models/response/auth/auth_response.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/repository/login_repository.dart';
import '../login_remote_data_source.dart';

@Injectable(as: LoginRepository)
class LoginRepositoryImpl extends LoginRepository {
  final LoginRemoteDataSource _loginRemoteDataSource;
  final SharedPrefUtils _sharedPrefUtils;
  LoginRepositoryImpl(this._loginRemoteDataSource, this._sharedPrefUtils);
  @override
  Future<ApiResult<AuthResponse>> login(LoginRequest request) async {
    var result = await _loginRemoteDataSource.login(request);
    if (result.isSuccess && result.getData()?.token != null) {
      await _sharedPrefUtils.saveToken(
        result.getData()!.token!,
        result.getData()!.user!.name!,
      );
    }
    return result;
  }
}
