// ignore_for_file: prefer_final_fields

import 'package:elegancia/features/network/api/api_services.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:elegancia/features/network/utils/dio_exception_handler.dart';
import 'package:injectable/injectable.dart';

import '../../../../network/models/request/add_product_to_cart.dart';
import '../../../../network/models/request/update_cart_qty.dart';
import '../../../../network/models/response/cart/cart_response.dart';
import 'cart_remote_data_source.dart';

@Injectable(as: CartRemoteDataSource)
class CartRemoteDataSourceImpl extends CartRemoteDataSource {
  ApiServices _apiServices;
  CartRemoteDataSourceImpl(this._apiServices);

  @override
  Future<ApiResult<CartResponse>> addProductToCart(String productId) async {
    try {
      await _apiServices.addProductToCart(
        AddProductToCart(productId: productId),
      );
      var response = await _apiServices.getCart();
      return SuccessApiResult(data: response);
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }

  @override
  Future<ApiResult<CartResponse>> getCart() async {
    try {
      var response = await _apiServices.getCart();
      return SuccessApiResult(data: response);
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }

  @override
  Future<ApiResult<CartResponse>> removeProductFromCart(
    String productId,
  ) async {
    try {
      var response = await _apiServices.removeProductFromCart(productId);
      return SuccessApiResult(data: response);
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }

  @override
  Future<ApiResult<CartResponse>> updateCartQty(
    String productId,
    int count,
  ) async {
    try {
      var response = await _apiServices.updateCartQty(
        productId,
        UpdateCartQty(count: count.toString()),
      );
      return SuccessApiResult(data: response);
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }
}
