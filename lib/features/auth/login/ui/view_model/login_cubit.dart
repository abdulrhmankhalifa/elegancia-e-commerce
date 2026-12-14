import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/base_states.dart';
import '../../../../network/models/request/login_request.dart';
import '../../domain/usecase/login_usecase.dart';
import 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase _loginUsecase;
  LoginCubit(this._loginUsecase)
    : super(LoginState(loginState: BaseStates.initial()));
  Future<void> login(String email, String password) async {
    emit(LoginState(loginState: BaseStates.loading()));
    var apiResult = await _loginUsecase.login(
      LoginRequest(email: email, password: password),
    );
    if (apiResult.isSuccess) {
      emit(
        LoginState(loginState: BaseStates.success(data: apiResult.getData())),
      );
    } else {
      emit(
        LoginState(
          loginState: BaseStates.error(errorMessage: apiResult.errorMessage),
        ),
      );
    }
  }
}
