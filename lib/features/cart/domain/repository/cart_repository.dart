import 'package:elegancia/features/cart/domain/entity/cart.dart';

import '../../../network/utils/api_result.dart';

abstract class CartRepository {
  Future<ApiResult<Cart>> addProductToCart(String productId);
  Future<ApiResult<Cart>> getCart();
  Future<ApiResult<Cart>> removeProductFromCart(String productId);
  Future<ApiResult<Cart>> updateCartQty(String productId, int count);
}
