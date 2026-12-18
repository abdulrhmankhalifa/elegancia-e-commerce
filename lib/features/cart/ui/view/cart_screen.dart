import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../common/widgets/build_header_widget.dart';
import '../../../ecommerce/domain/entity/product.dart';
import '../../../ecommerce/ui/common/widgets/product_shimmer_widget.dart';
import '../../../ecommerce/ui/products/widgets/cart_item_widget.dart';
import '../../domain/entity/cart.dart';
import '../view_model/cart_cubit.dart';
import '../view_model/cart_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late final CartCubit _cartCubit;

  @override
  void initState() {
    super.initState();
    _cartCubit = getIt<CartCubit>();
    _cartCubit.getCart();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cartCubit,
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                BuildHeaderWidget(
                  horizontalPadding: 16,
                  textTheme: AppTheme.lightTheme.textTheme,
                  headerName: 'Cart',
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: BlocBuilder<CartCubit, CartState>(
                    builder: (context, state) {
                      if (state.cartState.isLoading &&
                          state.cartState.data == null) {
                        return ProductShimmerWidget(columnCount: 2);
                      }
                      if (state.cartState.isSuccess ||
                          state.cartState.data != null) {
                        final Cart? cart = state.cartState.data;
                        final List<Product> products =
                            cart?.products.values.toList() ?? [];

                        if (products.isEmpty) {
                          return const Center(
                            child: Text(
                              'Your cart is empty',
                              style: TextStyle(
                                color: AppColors.onPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }

                        return ListView.separated(
                          itemCount: products.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 16),
                          itemBuilder: (context, index) {
                            final Product product = products[index];
                            final bool isProductLoading =
                                state.cartState.isLoading &&
                                state.productIds.contains(product.id);
                            return CartItemWidget(
                              product: product,
                              isProductLoading: isProductLoading,
                              cartCubit: _cartCubit,
                            );
                          },
                        );
                      }
                      if (state.cartState.isError) {
                        return Center(
                          child: Text(
                            state.cartState.errorMessage ??
                                'Failed to load cart',
                            style: const TextStyle(color: AppColors.onPrimary),
                          ),
                        );
                      }
                      return ProductShimmerWidget(columnCount: 2);
                    },
                  ),
                ),
                const SizedBox(height: 16),
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    return _buildBottomActionBar(
                      state.cartState.data?.totalCartPrice ?? 0,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomActionBar(num totalCartPrice) {
    final textTheme = AppTheme.lightTheme.textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total price: ${totalCartPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} EGP',
                style: textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Proceeding to checkout...'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: Text(
                'Check Out',
                style: textTheme.titleLarge?.copyWith(color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
