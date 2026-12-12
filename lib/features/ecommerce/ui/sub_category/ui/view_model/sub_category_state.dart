import 'package:elegancia/features/common/base_states.dart';
import 'package:elegancia/features/ecommerce/domain/entity/sub_category.dart';

class SubCategoryState {
  final BaseStates<List<SubCategory>> subCategoryApi;

  SubCategoryState({required this.subCategoryApi});
  factory SubCategoryState.initial() =>
      SubCategoryState(subCategoryApi: BaseStates.initial());
}
