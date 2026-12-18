import 'package:elegancia/features/common/base_states.dart';
import 'package:elegancia/features/ecommerce/domain/entity/product.dart';

import '../../domain/entity/cart.dart';

class CartState {
  BaseStates<Cart> cartState;
  List<String> productIds = [];

  CartState({required this.cartState, required this.productIds});

  CartState.initial() : cartState = BaseStates.initial();

  Product? getProductFromCart(String productId) {
    var cart = cartState.data;
    if (cart == null) {
      return null;
    }
    var product = cart.products[productId];
    return product;
  }

  bool isProductInCart(String productId) {
    var cart = cartState.data;
    if (cart == null) {
      return false;
    }
    return cart.products.containsKey(productId);
  }

  CartState copyWith({BaseStates<Cart>? cartState, List<String>? productIds}) {
    return CartState(
      cartState: cartState ?? this.cartState,
      productIds: productIds ?? this.productIds,
    );
  }
}
