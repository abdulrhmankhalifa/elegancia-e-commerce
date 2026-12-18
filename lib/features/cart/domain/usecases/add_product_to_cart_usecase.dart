import 'package:injectable/injectable.dart';

import '../../../network/utils/api_result.dart';
import '../entity/cart.dart';
import '../repository/cart_repository.dart';

@injectable
class AddProductToCartUsecase {
  final CartRepository _cartRepository;
  AddProductToCartUsecase(this._cartRepository);
  Future<ApiResult<Cart>> call(String productId) {
    return _cartRepository.addProductToCart(productId);
  }
}
