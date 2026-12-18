import 'package:elegancia/features/common/base_states.dart';
import 'package:elegancia/features/ecommerce/domain/usecases/get_categories_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'category_state.dart';

@injectable
class CategoryCubit extends Cubit<CategoryState> {
  GetCategoriesUsecase getCategoriesUseCase;
  CategoryCubit(this.getCategoriesUseCase) : super(CategoryState.initial());
  Future<void> getCategories() async {
    emit(CategoryState(categoriesApi: BaseStates.loading()));
    var apiResult = await getCategoriesUseCase.call();
    if (apiResult.isSuccess) {
      emit(
        CategoryState(
          categoriesApi: BaseStates.success(data: apiResult.getData()),
        ),
      );
    } else {
      emit(
        CategoryState(
          categoriesApi: BaseStates.error(errorMessage: apiResult.errorMessage),
        ),
      );
    }
  }
}
