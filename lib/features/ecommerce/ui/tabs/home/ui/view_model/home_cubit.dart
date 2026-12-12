import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../common/base_states.dart';
import '../../../../../domain/usecases/get_categories_usecase.dart';
import '../../../../../domain/usecases/get_products_usecase.dart';
import 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetCategoriesUsecase _getCategoriesUsecase;
  final GetProductsUsecase _getProductsUsecase;

  HomeCubit(this._getCategoriesUsecase, this._getProductsUsecase)
    : super(HomeState.initial());

  Future<void> getCategories() async {
    emit(state.copyWith(categoriesApi: BaseStates.loading()));
    var apiResult = await _getCategoriesUsecase.call();
    if (apiResult.isSuccess) {
      emit(
        state.copyWith(
          categoriesApi: BaseStates.success(data: apiResult.getData()),
        ),
      );
    } else {
      emit(
        state.copyWith(
          categoriesApi: BaseStates.error(errorMessage: apiResult.errorMessage),
        ),
      );
    }
  }

  Future<void> getProducts(String? categoryId) async {
    emit(state.copyWith(productsApi: BaseStates.loading()));
    var apiResult = await _getProductsUsecase.call();
    if (apiResult.isSuccess) {
      emit(
        state.copyWith(
          productsApi: BaseStates.success(data: apiResult.getData()),
        ),
      );
    } else {
      emit(
        state.copyWith(
          productsApi: BaseStates.error(errorMessage: apiResult.errorMessage),
        ),
      );
    }
  }
}
