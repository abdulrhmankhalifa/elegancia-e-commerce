import 'package:injectable/injectable.dart';

import '../../../network/utils/api_result.dart';
import '../entity/category.dart';
import '../repository/home_repository.dart';

@injectable
class GetCategoriesUsecase {
  final HomeRepository _homeRepository;

  GetCategoriesUsecase(this._homeRepository);

  Future<ApiResult<List<Category>>> call() => _homeRepository.getCategories();
}
