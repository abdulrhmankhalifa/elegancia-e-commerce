import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/constants/network_constants.dart';
import '../models/request/login_request.dart';
import '../models/response/auth/login_response.dart';

part 'api_services.g.dart';

@RestApi()
@injectable
abstract class ApiServices {
  @factoryMethod
  factory ApiServices(Dio dio) = _ApiServices;

  @POST(NetworkConstants.loginApi)
  Future<LoginResponse> login(@Body() LoginRequest request);
}
