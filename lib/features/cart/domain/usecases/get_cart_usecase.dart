import 'package:injectable/injectable.dart';

import '../../../network/utils/api_result.dart';
import '../entity/cart.dart';
import '../repository/cart_repository.dart';

@injectable
class GetCartUsecase {
  final CartRepository _cartRepository;
  GetCartUsecase(this._cartRepository);
  Future<ApiResult<Cart>> call() {
    return _cartRepository.getCart();
  }
}
