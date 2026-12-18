import 'package:cached_network_image/cached_network_image.dart';
import 'package:elegancia/features/ecommerce/ui/products/widgets/cart_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_vectors.dart';
import '../../../../core/di/di.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../cart/ui/view_model/cart_cubit.dart';
import '../../../cart/ui/view_model/cart_state.dart';
import '../../../common/widgets/primary_button.dart';
import '../../domain/entity/product.dart';
import '../common/widgets/shimmer_widget.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, this.product});

  final Product? product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _isFavorite = false;
  late final CartCubit _cartCubit;

  @override
  void initState() {
    super.initState();
    _cartCubit = getIt<CartCubit>();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.06)
                .clamp(16.0, 28.0)
                .toDouble();
            const verticalTop = 8.0;
            const verticalBottom = 18.0;
            final maxContentHeight =
                (constraints.maxHeight - verticalTop - verticalBottom)
                    .clamp(0.0, double.infinity)
                    .toDouble();

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                verticalTop,
                horizontalPadding,
                verticalBottom,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: maxContentHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildTopBar(context),
                        const SizedBox(height: 12),
                        _buildProductImage(constraints),
                        const SizedBox(height: 12),
                        _buildTitlePriceRow(textTheme),
                        const SizedBox(height: 16),
                        Text(
                          'Description:',
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.product!.description,
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 13.5,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 24),
                        _buildTotalAndQuantityRow(textTheme),
                        const SizedBox(height: 18),
                        PrimaryButton(
                          label: 'Continue Shopping',
                          trailingIcon: Icons.arrow_forward,
                          onPressed: () => Navigator.maybePop(context),
                        ),
                      ],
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

  Widget _buildTopBar(BuildContext context) {
    return Column(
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
            const Spacer(),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: SvgPicture.asset(
                  AppVectors.search,
                  width: 20,
                  height: 20,
                ),
              ),
            ),
            const SizedBox(width: 6),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                Navigator.push(context, AppRouter.cart);
              },
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: SvgPicture.asset(AppVectors.cart, width: 24, height: 24),
              ),
            ),
            const SizedBox(width: 6),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                setState(() {
                  _isFavorite = !_isFavorite;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: SvgPicture.asset(
                  _isFavorite ? AppVectors.inFavorite : AppVectors.favorite,
                  width: 20,
                  height: 20,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Divider(height: 1, thickness: 1.2, color: AppColors.onPrimary),
      ],
    );
  }

  Widget _buildProductImage(BoxConstraints constraints) {
    final maxImageHeight = (constraints.maxHeight * 0.44)
        .clamp(220.0, 400.0)
        .toDouble();

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxImageHeight),
      child: AspectRatio(
        aspectRatio: 0.85,
        child: Container(
          color: AppColors.white,
          child: widget.product!.imageCover != ""
              ? CachedNetworkImage(
                  imageUrl: widget.product!.imageCover,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => ShimmerBox(
                    width: constraints.maxWidth,
                    height: maxImageHeight,
                    radius: 4,
                  ),
                  errorWidget: (context, url, error) => const Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: AppColors.onPrimary,
                    ),
                  ),
                )
              // Temporary placeholder until product image assets/data are provided.
              : Center(
                  child: SvgPicture.asset(
                    AppVectors.shoppingBag,
                    width: 64,
                    height: 64,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildTitlePriceRow(TextTheme textTheme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.product!.title,
                style: textTheme.titleSmall?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                widget.product!.brand.name ?? '',
                style: textTheme.displaySmall?.copyWith(
                  fontSize: 12,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Wrap(
              spacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '${widget.product!.price}EGP',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.product!.priceAfterDiscount != 0)
                  Text(
                    '${widget.product!.priceAfterDiscount}EGP',
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      color: AppColors.onPrimary.withValues(alpha: 0.45),
                      decoration: TextDecoration.lineThrough,
                      decorationColor: AppColors.onPrimary.withValues(
                        alpha: 0.45,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '(${widget.product!.ratingsAverage})',
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
                const SizedBox(width: 3),
                SvgPicture.asset(AppVectors.star, width: 12, height: 12),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTotalAndQuantityRow(TextTheme textTheme) {
    final product = widget.product!;

    return BlocBuilder<CartCubit, CartState>(
      bloc: _cartCubit,
      builder: (context, state) {
        // Live product from the cart (null if it isn't in the cart yet)
        final cartProduct = state.getProductFromCart(product.id);
        final qty = cartProduct?.cartQty ?? 0;
        final isLoading =
            state.cartState.isLoading && state.productIds.contains(product.id);

        final total = product.price * qty;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Wrap(
                spacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Total Price:',
                    style: textTheme.titleSmall?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '$total',
                    style: textTheme.titleSmall?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (qty == 0)
              // Not in cart yet: show an "Add to cart" button instead of the selector
              ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () => _cartCubit.addProductToCart(product.id),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Add to cart',
                        style: TextStyle(color: Colors.white),
                      ),
              )
            else
              QuantitySelector(
                quantity: qty,
                onIncrease: () {
                  if (isLoading) return;
                  _cartCubit.updateCartQty(product.id, qty + 1);
                },
                onDecrease: () {
                  if (isLoading) return;
                  if (qty > 1) {
                    _cartCubit.updateCartQty(product.id, qty - 1);
                  } else {
                    _cartCubit.removeProductFromCart(product.id);
                  }
                },
              ),
          ],
        );
      },
    );
  }
}
