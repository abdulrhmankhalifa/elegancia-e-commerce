import 'package:cached_network_image/cached_network_image.dart';
import 'package:elegancia/features/ecommerce/ui/common/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/assets/app_vectors.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

/// A reusable product grid card with cart/wishlist actions, pricing, and rating.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.rating,
    this.oldPrice,
    this.imageAsset,
    this.isFavorite = false,
    this.isInCart = false,
    this.onTap,
    this.onFavoriteTap,
    this.onCartTap,
  });

  final String title;
  final String subtitle;
  final int price;
  final int? oldPrice;
  final double rating;
  final String? imageAsset;
  final bool isFavorite;
  final bool isInCart;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onCartTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;
    final width = MediaQuery.of(context).size.width;
    final height = width / 0.95;

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.onPrimary.withValues(alpha: 0.45),
              width: 1,
            ),
          ),
          padding: const EdgeInsets.all(6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                    aspectRatio: 0.95,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (imageAsset != null)
                            CachedNetworkImage(
                              imageUrl: imageAsset!,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => ShimmerBox(
                                height: height,
                                width: width * 0.43,
                                radius: 14,
                              ),
                              errorWidget: (context, url, error) =>
                                  Icon(Icons.error),
                            )
                          else
                            // Temporary placeholder until product image assets are added.
                            Container(
                              color: const Color(0xFFEDEDED),
                              alignment: Alignment.center,
                              child: SvgPicture.asset(
                                AppVectors.shoppingBag,
                                width: 40,
                                height: 40,
                              ),
                            ),
                          Positioned(
                            top: 4,
                            left: 4,
                            child: _OverlayIconButton(
                              icon: isInCart
                                  ? Icons.shopping_cart
                                  : Icons.shopping_cart_outlined,
                              onTap: onCartTap,
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: _OverlayIconButton(
                              icon: isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              onTap: onFavoriteTap,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 10,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.fromLTRB(2, 0, 2, 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 4,
                        runSpacing: 2,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (oldPrice != null && oldPrice != 0)
                            Text(
                              "$oldPrice",
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          if (oldPrice != null && oldPrice != 0)
                            Text(
                              "$price",
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 10,
                                color: AppColors.onPrimary.withValues(
                                  alpha: 0.45,
                                ),
                                decoration: TextDecoration.lineThrough,
                                decorationColor: AppColors.onPrimary.withValues(
                                  alpha: 0.45,
                                ),
                              ),
                            ),
                          if (oldPrice == null || oldPrice == 0)
                            Text(
                              "$price",
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "$rating",
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 2),
                        SvgPicture.asset(
                          AppVectors.star,
                          width: 12,
                          height: 12,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OverlayIconButton extends StatelessWidget {
  const _OverlayIconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 18, color: AppColors.onPrimary),
        ),
      ),
    );
  }
}
