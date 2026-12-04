import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/shared_pref/shared_pref_utils.dart';
import '../../../../../network/models/request/sign_up_request.dart';
import '../../../domain/repository/sign_up_repository.dart';
import '../sign_up_remote_data_source.dart';

@Injectable(as: SignUpRepository)
class SignUpRepositoryImpl extends SignUpRepository {
  final SignUpRemoteDataSource _signUpRemoteDataSource;
  final SharedPrefUtils _sharedPrefUtils;
  SignUpRepositoryImpl(this._signUpRemoteDataSource, this._sharedPrefUtils);
  @override
  Future<ApiResult<void>> signUp(SignUpRequest request) async {
    var result = await _signUpRemoteDataSource.signUp(request);
    return result;
  }
}
