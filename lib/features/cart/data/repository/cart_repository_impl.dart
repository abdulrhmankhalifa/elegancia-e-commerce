import 'package:elegancia/features/cart/data/mapper/cart_mapper.dart';
import 'package:elegancia/features/cart/data/repository/data_sources/cart_remote_data_source.dart';
import 'package:elegancia/features/cart/domain/entity/cart.dart';
import 'package:elegancia/features/network/utils/api_result.dart';
import 'package:injectable/injectable.dart';

import '../../../network/utils/dio_exception_handler.dart';
import '../../domain/repository/cart_repository.dart';

@Injectable(as: CartRepository)
class CartRepositoryImpl extends CartRepository {
  final CartRemoteDataSource _cartRemoteDataSource;
  final CartMapper _cartMapper;

  CartRepositoryImpl(this._cartRemoteDataSource, this._cartMapper);

  @override
  Future<ApiResult<Cart>> addProductToCart(String productId) async {
    try {
      var apiResult = await _cartRemoteDataSource.addProductToCart(productId);
      return SuccessApiResult(
        data: _cartMapper.mapCart(apiResult.getData()?.cart),
      );
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }

  @override
  Future<ApiResult<Cart>> getCart() async {
    try {
      var apiResult = await _cartRemoteDataSource.getCart();
      return SuccessApiResult(
        data: _cartMapper.mapCart(apiResult.getData()?.cart),
      );
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }

  @override
  Future<ApiResult<Cart>> removeProductFromCart(String productId) async {
    try {
      var apiResult = await _cartRemoteDataSource.removeProductFromCart(
        productId,
      );
      return SuccessApiResult(
        data: _cartMapper.mapCart(apiResult.getData()?.cart),
      );
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }

  @override
  Future<ApiResult<Cart>> updateCartQty(String productId, int count) async {
    try {
      var apiResult = await _cartRemoteDataSource.updateCartQty(
        productId,
        count,
      );
      return SuccessApiResult(
        data: _cartMapper.mapCart(apiResult.getData()?.cart),
      );
    } catch (e) {
      return dioExceptionHandler(e);
    }
  }
}
