import 'package:elegancia/features/common/base_states.dart';
import 'package:elegancia/features/network/models/response/auth/auth_response.dart';

class LoginState {
  BaseStates<AuthResponse> loginState = BaseStates.initial();
  LoginState({required this.loginState});
}
