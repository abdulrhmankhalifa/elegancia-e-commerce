import 'package:cached_network_image/cached_network_image.dart';
import 'package:elegancia/features/ecommerce/ui/common/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/assets/app_vectors.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

/// A reusable categories preview card with a portrait image container and label.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.title,
    required this.width,
    this.imageAsset,
    this.onTap,
  });

  final String title;
  final double width;
  final String? imageAsset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;
    final widthMedia = MediaQuery.of(context).size.width;
    final height = widthMedia / 0.78;

    return SizedBox(
      width: width,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: 0.78,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: imageAsset != null
                    ? CachedNetworkImage(
                        imageUrl: imageAsset!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) =>
                            ShimmerBox(height: height, width: width * 0.353, radius: 14),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      )
                    // Temporary placeholder until category image assets are added.
                    : Container(
                        color: AppColors.inputFill,
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          AppVectors.clotheHanger,
                          width: 36,
                          height: 36,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
