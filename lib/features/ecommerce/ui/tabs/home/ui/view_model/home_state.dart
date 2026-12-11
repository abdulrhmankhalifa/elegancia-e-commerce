import 'package:elegancia/features/common/base_states.dart';

import '../../../../../domain/entity/category.dart';
import '../../../../../domain/entity/product.dart';

class HomeState {
  late BaseStates<List<Category>> categoriesApi;
  late BaseStates<List<Product>> productsApi;

  HomeState({required this.categoriesApi, required this.productsApi});

  HomeState.initial() {
    categoriesApi = BaseStates.initial();
    productsApi = BaseStates.initial();
  }
  HomeState copyWith({
    BaseStates<List<Category>>? categoriesApi,
    BaseStates<List<Product>>? productsApi,
  }) {
    return HomeState(
      categoriesApi: categoriesApi ?? this.categoriesApi,
      productsApi: productsApi ?? this.productsApi,
    );
  }
}
