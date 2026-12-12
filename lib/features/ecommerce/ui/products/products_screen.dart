import 'package:elegancia/features/ecommerce/ui/common/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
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
  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;
    final Set<String> favoriteIds = <String>{};
    final Set<String> cartIds = <String>{};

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
                    _buildHeader(context, horizontalPadding, textTheme),
                    const SizedBox(height: 16),
                    BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                        if (!state.productsApi.isSuccess) {
                          return ProductShimmerWidget(columnCount: 2);
                        }

                        final products = state.productsApi.data ?? [];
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
                              rowChildren.add(
                                Expanded(
                                  child: ProductCard(
                                    title: product.title,
                                    subtitle: product.description,
                                    price: product.price,
                                    oldPrice: product.priceAfterDiscount,
                                    rating: product.ratingsAverage,
                                    imageAsset: product.imageCover,
                                    isFavorite: favoriteIds.contains(
                                      product.id,
                                    ),
                                    isInCart: cartIds.contains(product.id),
                                    onTap: () {},
                                    onFavoriteTap: () {
                                      setState(() {
                                        if (!favoriteIds.remove(product.id)) {
                                          favoriteIds.add(product.id);
                                        }
                                      });
                                    },
                                    onCartTap: () {
                                      setState(() {
                                        if (!cartIds.remove(product.id)) {
                                          cartIds.add(product.id);
                                        }
                                      });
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
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: rowChildren,
                              ),
                            ),
                          );
                        }

                        return Column(children: rows);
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

  Widget _buildHeader(
    BuildContext context,
    double horizontalPadding,
    TextTheme textTheme,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => Navigator.maybePop(context),
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(2, 6, 8, 6),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: AppColors.onPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.categoryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1.2, color: AppColors.onPrimary),
        ],
      ),
    );
  }
}
