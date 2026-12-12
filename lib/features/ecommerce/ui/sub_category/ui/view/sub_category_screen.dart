import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../core/assets/app_vectors.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../core/theme/app_theme.dart';
import '../../../common/widgets/category_card.dart';
import '../../../common/widgets/shimmer_widget.dart';
import '../view_model/sub_category_cubit.dart';
import '../view_model/sub_category_state.dart';

class SubCategoryScreen extends StatelessWidget {
  final String categoryName;
  const SubCategoryScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.06)
                .clamp(16.0, 28.0)
                .toDouble();
            final columns = constraints.maxWidth >= 600 ? 4 : 3;
            const gridSpacing = 12.0;
            final availableWidth =
                constraints.maxWidth - (horizontalPadding * 2);
            final cardWidth =
                ((availableWidth - gridSpacing * (columns - 1)) / columns)
                    .floorToDouble();

            return SingleChildScrollView(
              padding: const EdgeInsets.only(top: 10, bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context, horizontalPadding, textTheme),
                  const SizedBox(height: 16),
                  BlocBuilder<SubCategoryCubit, SubCategoryState>(
                    builder: (context, state) {
                      if (state.subCategoryApi.isSuccess) {
                        var subCategories = state.subCategoryApi.data;
                        if (subCategories!.isEmpty) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 48),
                              child: Center(
                                child: Text(
                                  'No subcategories found',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else {
                          return Wrap(
                            spacing: gridSpacing,
                            runSpacing: 16,
                            children: [
                              for (final subCategory in subCategories)
                                CategoryCard(
                                  title: subCategory.name,
                                  width: cardWidth,
                                  onTap: () {},
                                ),
                            ],
                          );
                        }
                      } else {
                        return AppShimmer(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (var i = 0; i < 3; i++) ...[
                                  if (i > 0) const SizedBox(width: 12),
                                  ShimmerBox(
                                    width: width * 0.288,
                                    height: width / 0.55,
                                    radius: 14,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: const _SubCategoryBottomBar(),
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
                  categoryName,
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

class _SubCategoryBottomBar extends StatelessWidget {
  const _SubCategoryBottomBar();

  static const List<({String icon, String label})> _items = [
    (icon: AppVectors.homeTab, label: 'Home'),
    (icon: AppVectors.categoryTab, label: 'Categories'),
    (icon: AppVectors.wishlistTab, label: 'Wishlist'),
    (icon: AppVectors.profileTab, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.onPrimary,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 58,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              final item = _items[index];

              return Expanded(
                child: Semantics(
                  label: item.label,
                  selected: index == 1,
                  button: true,
                  child: InkWell(
                    onTap: () {},
                    child: SizedBox(
                      height: 58,
                      child: Center(
                        child: SvgPicture.asset(
                          item.icon,
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
