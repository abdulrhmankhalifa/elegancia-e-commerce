import 'package:elegancia/features/cart/ui/view_model/cart_cubit.dart';
import 'package:elegancia/features/cart/ui/view_model/cart_state.dart';
import 'package:elegancia/features/ecommerce/ui/common/widgets/product_card.dart';
import 'package:elegancia/features/ecommerce/ui/products/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../../core/di/di.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../common/widgets/build_header_widget.dart';
import '../../domain/entity/product.dart';
import '../common/widgets/product_shimmer_widget.dart';
import '../tabs/home/ui/view_model/home_cubit.dart';
import '../tabs/home/ui/view_model/home_state.dart';

class ProductsScreen extends StatefulWidget {
  final String categoryName;
  const ProductsScreen({super.key, required this.categoryName});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final Set<String> _favoriteIds = <String>{};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.06)
                .clamp(16.0, 28.0)
                .toDouble();
            const gridSpacing = 12.0;
            return SingleChildScrollView(
              padding: const EdgeInsets.only(top: 10, bottom: 24),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: gridSpacing),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    BuildHeaderWidget(
                      horizontalPadding: horizontalPadding,
                      textTheme: AppTheme.lightTheme.textTheme,
                      headerName: widget.categoryName,
                    ),
                    const SizedBox(height: 16),
                    BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, homeState) {
                        if (!homeState.productsApi.isSuccess) {
                          return ProductShimmerWidget(columnCount: 2);
                        }

                        final products = homeState.productsApi.data ?? [];

                        return BlocBuilder<CartCubit, CartState>(
                          bloc: getIt<CartCubit>(),
                          builder: (context, cartState) {
                            final rows = <Widget>[];

                            for (var i = 0; i < products.length; i += 2) {
                              if (i > 0) rows.add(const SizedBox(height: 12));

                              final rowChildren = <Widget>[];
                              for (var col = 0; col < 2; col++) {
                                if (col > 0) {
                                  rowChildren.add(const SizedBox(width: 12));
                                }

                                final itemIndex = i + col;
                                if (itemIndex < products.length) {
                                  final product = products[itemIndex];
                                  final bool isInCart = cartState
                                      .isProductInCart(product.id);
                                  rowChildren.add(
                                    Expanded(
                                      child: ProductCard(
                                        title: product.title,
                                        subtitle: product.description,
                                        price: product.price,
                                        oldPrice: product.priceAfterDiscount,
                                        rating: product.ratingsAverage,
                                        imageAsset: product.imageCover,
                                        isFavorite: _favoriteIds.contains(
                                          product.id,
                                        ),
                                        isInCart: isInCart,
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ProductDetailsScreen(
                                                    product: Product(
                                                      sold: product.sold,
                                                      images: product.images,
                                                      ratingsQuantity: product
                                                          .ratingsQuantity,
                                                      title: product.title,
                                                      description:
                                                          product.description,
                                                      quantity:
                                                          product.quantity,
                                                      price: product.price,
                                                      brand: product.brand,
                                                      imageCover:
                                                          product.imageCover,
                                                      ratingsAverage: product
                                                          .ratingsAverage,
                                                      id: product.id,
                                                      priceAfterDiscount: product
                                                          .priceAfterDiscount,
                                                    ),
                                                  ),
                                            ),
                                          );
                                        },
                                        onFavoriteTap: () {
                                          setState(() {
                                            if (!_favoriteIds.remove(
                                              product.id,
                                            )) {
                                              _favoriteIds.add(product.id);
                                            }
                                          });
                                        },
                                        onCartTap: () {
                                          if (isInCart) {
                                            getIt<CartCubit>()
                                                .removeProductFromCart(
                                                  product.id,
                                                );
                                            Fluttertoast.showToast(
                                              msg: 'Product removed from cart',
                                              backgroundColor:
                                                  AppColors.secondary,
                                              textColor: Colors.white,
                                            );
                                          } else {
                                            getIt<CartCubit>().addProductToCart(
                                              product.id,
                                            );
                                            Fluttertoast.showToast(
                                              msg: 'Product added to cart',
                                              backgroundColor: Colors.green,
                                              textColor: Colors.white,
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  );
                                } else {
                                  rowChildren.add(
                                    const Expanded(child: SizedBox.shrink()),
                                  );
                                }
                              }

                              rows.add(
                                IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: rowChildren,
                                  ),
                                ),
                              );
                            }

                            return Column(children: rows);
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
