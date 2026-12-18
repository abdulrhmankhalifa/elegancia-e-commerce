import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../cart/ui/view_model/cart_cubit.dart';
import '../../../domain/entity/product.dart';

class CartItemWidget extends StatelessWidget {
  final Product product;
  final bool isProductLoading;
  final CartCubit cartCubit;

  const CartItemWidget({
    super.key,
    required this.product,
    required this.isProductLoading,
    required this.cartCubit,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return SizedBox(
      height: 160,
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: width * 0.31,
                  height: height * 0.2,
                  color: Colors.white,
                  child: CachedNetworkImage(
                    imageUrl: product.imageCover,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.onPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.brand.name ?? '',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.onPrimary.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Prices
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${product.price} EGP',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.onPrimary,
                          ),
                        ),
                        if (product.priceAfterDiscount != 0) ...[
                          const SizedBox(width: 16),
                          Text(
                            '${product.priceAfterDiscount} EGP',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.onPrimary.withValues(alpha: 0.5),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Spacer(),

                    // Item total + quantity selector
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total: ${(product.price * product.cartQty)} EGP',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.onPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        QuantitySelector(
                          quantity: product.cartQty,
                          onIncrease: () => cartCubit.updateCartQty(
                            product.id,
                            product.cartQty + 1,
                          ),
                          onDecrease: () {
                            if (product.cartQty > 1) {
                              cartCubit.updateCartQty(
                                product.id,
                                product.cartQty - 1,
                              );
                            } else {
                              cartCubit.removeProductFromCart(product.id);
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isProductLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black26,
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.onPrimary),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    return Container(
      height: height * 0.03,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.onPrimary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onDecrease,
            child: const Icon(Icons.remove, color: Colors.white, size: 16),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              '$quantity',
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          InkWell(
            onTap: onIncrease,
            child: const Icon(Icons.add, color: Colors.white, size: 16),
          ),
        ],
      ),
    );
  }
}
