import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../common/base_states.dart';
import '../../domain/usecases/add_product_to_cart_usecase.dart';
import '../../domain/usecases/get_cart_usecase.dart';
import '../../domain/usecases/remove_product_to_cart_usecase.dart';
import '../../domain/usecases/update_cart_qty_usecase.dart';
import 'cart_state.dart';

@Singleton()
class CartCubit extends Cubit<CartState> {
  final AddProductToCartUsecase _addProductToCartUsecase;
  final GetCartUsecase _getCartUsecase;
  final RemoveProductFromCartUsecase _removeProductFromCartUsecase;
  final UpdateCartQtyUsecase _updateCartQtyUsecase;

  CartCubit(
    this._addProductToCartUsecase,
    this._getCartUsecase,
    this._removeProductFromCartUsecase,
    this._updateCartQtyUsecase,
  ) : super(CartState.initial());

  Future<void> addProductToCart(String productId) async {
    List<String> currentProductIds = List<String>.from(state.productIds);
    if (!currentProductIds.contains(productId)) {
      currentProductIds.add(productId);
    }
    emit(
      state.copyWith(
        cartState: BaseStates.loading(data: state.cartState.data),
        productIds: currentProductIds,
      ),
    );
    var result = await _addProductToCartUsecase.call(productId);
    List<String> updatedProductIds = List<String>.from(state.productIds);
    updatedProductIds.remove(productId);

    if (result.isSuccess) {
      emit(
        state.copyWith(
          cartState: BaseStates.success(data: result.getData()),
          productIds: updatedProductIds,
        ),
      );
    } else {
      emit(
        state.copyWith(
          cartState: BaseStates.error(
            errorMessage: result.errorMessage,
            data: state.cartState.data,
          ),
          productIds: updatedProductIds,
        ),
      );
    }
  }

  Future<void> getCart() async {
    emit(
      state.copyWith(cartState: BaseStates.loading(data: state.cartState.data)),
    );
    var result = await _getCartUsecase.call();
    if (result.isSuccess) {
      emit(
        state.copyWith(cartState: BaseStates.success(data: result.getData())),
      );
    } else {
      emit(
        state.copyWith(
          cartState: BaseStates.error(
            errorMessage: result.errorMessage,
            data: state.cartState.data,
          ),
        ),
      );
    }
  }

  Future<void> removeProductFromCart(String productId) async {
    List<String> currentProductIds = List<String>.from(state.productIds);
    if (!currentProductIds.contains(productId)) {
      currentProductIds.add(productId);
    }
    emit(
      state.copyWith(
        cartState: BaseStates.loading(data: state.cartState.data),
        productIds: currentProductIds,
      ),
    );
    var result = await _removeProductFromCartUsecase.call(productId);
    List<String> updatedProductIds = List<String>.from(state.productIds);
    updatedProductIds.remove(productId);

    if (result.isSuccess) {
      emit(
        state.copyWith(
          cartState: BaseStates.success(data: result.getData()),
          productIds: updatedProductIds,
        ),
      );
    } else {
      emit(
        state.copyWith(
          cartState: BaseStates.error(
            errorMessage: result.errorMessage,
            data: state.cartState.data,
          ),
          productIds: updatedProductIds,
        ),
      );
    }
  }

  Future<void> updateCartQty(String productId, int count) async {
    List<String> currentProductIds = List<String>.from(state.productIds);
    if (!currentProductIds.contains(productId)) {
      currentProductIds.add(productId);
    }
    emit(
      state.copyWith(
        cartState: BaseStates.loading(data: state.cartState.data),
        productIds: currentProductIds,
      ),
    );
    var result = await _updateCartQtyUsecase.call(productId, count);
    List<String> updatedProductIds = List<String>.from(state.productIds);
    updatedProductIds.remove(productId);

    if (result.isSuccess) {
      emit(
        state.copyWith(
          cartState: BaseStates.success(data: result.getData()),
          productIds: updatedProductIds,
        ),
      );
    } else {
      emit(
        state.copyWith(
          cartState: BaseStates.error(
            errorMessage: result.errorMessage,
            data: state.cartState.data,
          ),
          productIds: updatedProductIds,
        ),
      );
    }
  }
}
