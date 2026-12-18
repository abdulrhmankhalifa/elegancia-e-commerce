import 'package:elegancia/features/common/base_states.dart';

import '../../../../../domain/entity/category.dart';
import '../../../../../domain/entity/product.dart';

class HomeState {
  late BaseStates<List<Category>> categoriesApi;
  late BaseStates<List<Product>> productsApi;
  final bool isLoadingMore;

  HomeState({
    required this.categoriesApi,
    required this.productsApi,
    this.isLoadingMore = false,
  });

  HomeState.initial()
    : categoriesApi = BaseStates.initial(),
      productsApi = BaseStates.initial(),
      isLoadingMore = false;

  HomeState copyWith({
    BaseStates<List<Category>>? categoriesApi,
    BaseStates<List<Product>>? productsApi,
    bool? isLoadingMore,
  }) {
    return HomeState(
      categoriesApi: categoriesApi ?? this.categoriesApi,
      productsApi: productsApi ?? this.productsApi,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}
