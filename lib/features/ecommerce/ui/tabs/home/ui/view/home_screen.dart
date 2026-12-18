import 'package:elegancia/features/cart/ui/view_model/cart_cubit.dart';
import 'package:elegancia/features/ecommerce/domain/entity/product.dart';
import 'package:elegancia/features/ecommerce/ui/common/widgets/top_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../../../../core/constants/home_constants.dart';
import '../../../../../../../core/di/di.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_theme.dart';
import '../../../../../../cart/ui/view_model/cart_state.dart';
import '../../../../common/widgets/app_search_bar.dart';
import '../../../../common/widgets/category_card.dart';
import '../../../../common/widgets/product_card.dart';
import '../../../../common/widgets/product_shimmer_widget.dart';
import '../../../../common/widgets/shimmer_widget.dart';
import '../../../../products/product_details_screen.dart';
import '../../../../products/products_screen.dart';
import '../view_model/home_cubit.dart';
import '../view_model/home_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.onAllCategoriesTap});

  final VoidCallback? onAllCategoriesTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _initialBannerPage = 300;

  late final PageController _bannerController;
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteIds = <String>{};
  int _currentBannerIndex = 0;
  HomeCubit cubit = getIt();

  @override
  void initState() {
    super.initState();
    cubit.getCategories();
    cubit.getProducts(null);
    getIt<CartCubit>().getCart(); // <-- add this
    _bannerController = PageController(
      initialPage: _initialBannerPage,
      viewportFraction: 0.78,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;

    return BlocProvider(
      create: (context) => cubit,
      child: ColoredBox(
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
              final bannerHeight = (constraints.maxWidth * 0.34)
                  .clamp(124.0, 185.0)
                  .toDouble();
              final categoryWidth = (constraints.maxWidth * 0.32)
                  .clamp(108.0, 150.0)
                  .toDouble();
              final productColumns = constraints.maxWidth >= 600 ? 3 : 2;

              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.only(top: 8, bottom: 20),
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
                        onSubmitted: (_) => FocusScope.of(context).unfocus(),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _buildBannerCarousel(bannerHeight),
                    const SizedBox(height: 10),
                    _buildBannerIndicators(),
                    const SizedBox(height: 22),
                    _buildCategoriesHeader(horizontalPadding, textTheme),
                    const SizedBox(height: 12),
                    _buildCategoriesList(horizontalPadding, categoryWidth),
                    const SizedBox(height: 24),
                    Center(
                      child: Text(
                        HomeConstants.selectedForYou,
                        style: textTheme.titleSmall?.copyWith(
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: _buildProductGrid(productColumns),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBannerCarousel(double bannerHeight) {
    final banners = HomeConstants.banners;

    return SizedBox(
      height: bannerHeight,
      child: PageView.builder(
        controller: _bannerController,
        onPageChanged: (page) {
          setState(() {
            _currentBannerIndex = page % banners.length;
          });
        },
        itemBuilder: (context, index) {
          final banner = banners[index % banners.length];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: banner.imageAsset != null
                  ? Image.asset(banner.imageAsset!, fit: BoxFit.cover)
                  // Temporary placeholder until promo banner assets are added.
                  : _BannerPlaceholder(banner: banner),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBannerIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(HomeConstants.banners.length, (index) {
        final isActive = index == _currentBannerIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? AppColors.onPrimary
                : AppColors.onPrimary.withValues(alpha: 0.22),
          ),
        );
      }),
    );
  }

  Widget _buildCategoriesHeader(double horizontalPadding, TextTheme textTheme) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              HomeConstants.exploreCategories,
              style: textTheme.titleSmall?.copyWith(
                letterSpacing: 0.4,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            borderRadius: BorderRadius.circular(4),
            onTap: widget.onAllCategoriesTap ?? () {},
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
              child: Text(
                HomeConstants.allCategories,
                style: textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList(double horizontalPadding, double categoryWidth) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.categoriesApi.isSuccess) {
          var categories = state.categoriesApi.data;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < categories!.length; i++) ...[
                  if (i > 0) const SizedBox(width: 12),
                  CategoryCard(
                    title: categories[i].name,
                    imageAsset: categories[i].image,
                    width: categoryWidth,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (context) =>
                                getIt<HomeCubit>()
                                  ..getProducts(categories[i].id),
                            child: ProductsScreen(
                              categoryName: categories[i].name,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
          );
        } else {
          return AppShimmer(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < 5; i++) ...[
                    if (i > 0) const SizedBox(width: 12),
                    ShimmerBox(
                      width: categoryWidth,
                      height: categoryWidth / 0.78,
                      radius: 14,
                    ),
                  ],
                ],
              ),
            ),
          );
        }
      },
    );
  }

  Widget _buildProductGrid(int columnCount) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (!state.productsApi.isSuccess) {
          return ProductShimmerWidget(columnCount: columnCount);
        }

        final products = state.productsApi.data ?? [];

        return BlocBuilder<CartCubit, CartState>(
          bloc: getIt<CartCubit>(),
          builder: (context, cartState) {
            final rows = <Widget>[];

            for (var i = 0; i < products.length; i += columnCount) {
              if (i > 0) rows.add(const SizedBox(height: 12));

              final rowChildren = <Widget>[];
              for (var col = 0; col < columnCount; col++) {
                if (col > 0) rowChildren.add(const SizedBox(width: 12));

                final itemIndex = i + col;
                if (itemIndex < products.length) {
                  final product = products[itemIndex];
                  final isInCart = cartState.isProductInCart(product.id);

                  rowChildren.add(
                    Expanded(
                      child: ProductCard(
                        title: product.title,
                        subtitle: product.description,
                        price: product.price,
                        oldPrice: product.priceAfterDiscount,
                        rating: product.ratingsAverage,
                        imageAsset: product.imageCover,
                        isFavorite: _favoriteIds.contains(product.id),
                        isInCart: isInCart,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailsScreen(
                                product: Product(
                                  sold: product.sold,
                                  images: product.images,
                                  ratingsQuantity: product.ratingsQuantity,
                                  title: product.title,
                                  description: product.description,
                                  quantity: product.quantity,
                                  price: product.price,
                                  brand: product.brand,
                                  imageCover: product.imageCover,
                                  ratingsAverage: product.ratingsAverage,
                                  id: product.id,
                                  priceAfterDiscount:
                                      product.priceAfterDiscount,
                                ),
                              ),
                            ),
                          );
                        },
                        onFavoriteTap: () {
                          setState(() {
                            if (!_favoriteIds.remove(product.id)) {
                              _favoriteIds.add(product.id);
                            }
                          });
                        },
                        onCartTap: () {
                          final cartCubit = getIt<CartCubit>();
                          if (isInCart) {
                            cartCubit.removeProductFromCart(product.id);
                            Fluttertoast.showToast(
                              msg: 'Product removed from cart',
                              backgroundColor: AppColors.secondary,
                              textColor: Colors.white,
                            );
                          } else {
                            cartCubit.addProductToCart(product.id);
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
                  rowChildren.add(const Expanded(child: SizedBox.shrink()));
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
        );
      },
    );
  }

  @override
  void dispose() {
    _bannerController.dispose();
    _searchController.dispose();
    super.dispose();
  }
}

class _BannerPlaceholder extends StatelessWidget {
  const _BannerPlaceholder({required this.banner});

  final MockBannerItem banner;

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [banner.accentColor, banner.backgroundColor],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: -12,
            top: -12,
            child: Icon(
              Icons.local_offer_outlined,
              size: 72,
              color: AppColors.white.withValues(alpha: 0.16),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  banner.title,
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                banner.subtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.white.withValues(alpha: 0.92),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
