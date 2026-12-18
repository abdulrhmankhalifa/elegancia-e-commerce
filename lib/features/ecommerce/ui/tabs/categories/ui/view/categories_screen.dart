import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/constants/home_constants.dart';
import '../../../../../../../core/di/di.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../common/widgets/app_search_bar.dart';
import '../../../../common/widgets/category_card.dart';
import '../../../../common/widgets/shimmer_widget.dart';
import '../../../../common/widgets/top_bar_widget.dart';
import '../../../../sub_category/ui/view/sub_category_screen.dart';
import '../../../../sub_category/ui/view_model/sub_category_cubit.dart';
import '../view_model/category_cubit.dart';
import '../view_model/category_state.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return ColoredBox(
      color: AppColors.primary,
      child: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = (constraints.maxWidth * 0.05)
                .clamp(16.0, 28.0)
                .toDouble();
            final logoWidth = (constraints.maxWidth * 0.27)
                .clamp(96.0, 130.0)
                .toDouble();
            final columns = constraints.maxWidth >= 600 ? 3 : 2;
            const gridSpacing = 14.0;
            final availableWidth =
                constraints.maxWidth - (horizontalPadding * 2);
            final cardWidth =
                ((availableWidth - gridSpacing * (columns - 1)) / columns)
                    .floorToDouble();

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TopBarWidget(
                    horizontalPadding: horizontalPadding,
                    logoWidth: logoWidth,
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: AppSearchBar(
                      hintText: HomeConstants.searchHint,
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      onSubmitted: (_) => FocusScope.of(context).unfocus(),
                    ),
                  ),
                  const SizedBox(height: 22),
                  BlocBuilder<CategoryCubit, CategoryState>(
                    builder: (context, state) {
                      if (state.categoriesApi.isSuccess) {
                        final categories = state.categoriesApi.data ?? [];
                        return Center(
                          child: Wrap(
                            spacing: gridSpacing,
                            runSpacing: 18,
                            children: [
                              for (final category in categories)
                                CategoryCard(
                                  title: category.name,
                                  width: cardWidth,
                                  imageAsset: category.image,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BlocProvider(
                                          create: (context) =>
                                              getIt<SubCategoryCubit>()
                                                ..getSubCategories(category.id),
                                          child: SubCategoryScreen(
                                            categoryName: category.name,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ),
                        );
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
                                for (var i = 0; i < 5; i++) ...[
                                  if (i > 0) const SizedBox(width: 12),
                                  ShimmerBox(
                                    width: width * 0.44,
                                    height: width / 0.78,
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
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
