import 'package:elegancia/features/common/base_states.dart';
import 'package:elegancia/features/ecommerce/domain/usecases/get_sub_category_usecase.dart';
import 'package:elegancia/features/ecommerce/ui/sub_category/ui/view_model/sub_category_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SubCategoryCubit extends Cubit<SubCategoryState> {
  GetSubCategoryUsecase getSubCategoriesUseCase;

  SubCategoryCubit(this.getSubCategoriesUseCase)
    : super(SubCategoryState.initial());
  Future<void> getSubCategories(String categoryId) async {
    emit(SubCategoryState(subCategoryApi: BaseStates.loading()));
    var apiResult = await getSubCategoriesUseCase.getSubCategories(categoryId);
    if (apiResult.isSuccess) {
      emit(
        SubCategoryState(
          subCategoryApi: BaseStates.success(data: apiResult.getData()),
        ),
      );
    } else {
      emit(
        SubCategoryState(
          subCategoryApi: BaseStates.error(
            errorMessage: apiResult.errorMessage,
          ),
        ),
      );
    }
  }
}
