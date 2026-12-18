import 'package:elegancia/features/auth/sign_up/ui/view_model/sign_up_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/base_states.dart';
import '../../../../network/models/request/sign_up_request.dart';
import '../../domain/usecase/sign_up_usecase.dart';

@injectable
class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUsecase _signUpUsecase;
  SignUpCubit(this._signUpUsecase)
    : super(SignUpState(signUpState: BaseStates.initial()));
  Future<void> signUp(
    String email,
    String password,
    String fullName,
    String phoneNumber,
    String confirmPassword,
  ) async {
    emit(SignUpState(signUpState: BaseStates.loading()));
    var apiResult = await _signUpUsecase.signUp(
      SignUpRequest(
        email: email,
        password: password,
        name: fullName,
        phone: phoneNumber,
        rePassword: confirmPassword,
      ),
    );
    if (apiResult.isSuccess) {
      emit(SignUpState(signUpState: BaseStates.success(data: apiResult.getData())));
    } else {
      emit(
        SignUpState(
          signUpState: BaseStates.error(errorMessage: apiResult.errorMessage),
        ),
      );
    }
  }
}
