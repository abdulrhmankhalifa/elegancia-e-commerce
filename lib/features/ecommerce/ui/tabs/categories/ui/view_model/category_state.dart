import 'package:elegancia/features/common/base_states.dart';

import '../../../../../domain/entity/category.dart';

class CategoryState {
  final BaseStates<List<Category>> categoriesApi;

  CategoryState({required this.categoriesApi});
  factory CategoryState.initial() {
    return CategoryState(categoriesApi: BaseStates.initial());
  }
}
