import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/constants/network_constants.dart';
import '../models/request/login_request.dart';
import '../models/request/sign_up_request.dart';
import '../models/response/auth/auth_response.dart';
import '../models/response/ecommerce/categories/categories_response.dart';
import '../models/response/ecommerce/products/products_response.dart';

part 'api_services.g.dart';

@RestApi()
@injectable
abstract class ApiServices {
  @factoryMethod
  factory ApiServices(Dio dio) = _ApiServices;

  @POST(NetworkConstants.loginApi)
  Future<AuthResponse> login(@Body() LoginRequest request);

  @POST(NetworkConstants.signUpApi)
  Future<AuthResponse> signUp(@Body() SignUpRequest request);

  @GET(NetworkConstants.productsApi)
  Future<ProductsResponse> getProducts(@Query('categoryId') String? categoryId);
  @GET(NetworkConstants.categoriesApi)
  Future<CategoriesResponse> getCategories();

  @GET(NetworkConstants.subCategoriesApi)
  Future<CategoriesResponse> getSubCategories(
    @Path('categoryId') String? categoryId,
  );
}
