import 'package:elegancia/features/ecommerce/ui/common/widgets/shimmer_widget.dart';
import 'package:flutter/material.dart';

class ProductShimmerWidget extends StatelessWidget {
  final int columnCount;
  const ProductShimmerWidget({super.key, required this.columnCount});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: [
          for (var r = 0; r < 3; r++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var c = 0; c < columnCount; c++) ...[
                    if (c > 0) const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AspectRatio(
                            aspectRatio: 1,
                            child: ShimmerBox(radius: 14),
                          ),
                          const SizedBox(height: 8),
                          const ShimmerBox(
                            width: double.infinity,
                            height: 14,
                            radius: 6,
                          ),
                          const SizedBox(height: 6),
                          const ShimmerBox(width: 80, height: 12, radius: 6),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
