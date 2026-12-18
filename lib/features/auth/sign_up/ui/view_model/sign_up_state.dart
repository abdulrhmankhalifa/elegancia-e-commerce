import 'package:elegancia/features/common/base_states.dart';
import 'package:elegancia/features/network/models/response/auth/auth_response.dart';

class SignUpState {
  BaseStates<AuthResponse> signUpState = BaseStates.initial();
  SignUpState({required this.signUpState});
}
