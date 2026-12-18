import 'package:injectable/injectable.dart';

import '../../../network/utils/api_result.dart';
import '../entity/product.dart';
import '../repository/home_repository.dart';

@injectable
class GetProductsUsecase {
  final HomeRepository _homeRepository;

  GetProductsUsecase(this._homeRepository);

  Future<ApiResult<List<Product>>> call({String? categoryId}) =>
      _homeRepository.getProducts(categoryId: categoryId);
}
