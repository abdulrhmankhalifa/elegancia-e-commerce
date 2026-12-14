import 'package:elegancia/features/ecommerce/ui/tabs/categories/ui/view_model/category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_vectors.dart';
import '../../../../core/di/di.dart';
import '../../../../core/theme/app_colors.dart';
import '../tabs/categories/ui/view/categories_screen.dart';
import '../tabs/home/ui/view/home_screen.dart';
import '../tabs/profile/ui/view/profile_screen.dart';
import '../tabs/wishlist/wishlist_screen.dart';

class MainTabsScreen extends StatefulWidget {
  final String userName;
  const MainTabsScreen({super.key, required this.userName});

  @override
  State<MainTabsScreen> createState() => _MainTabsScreenState();
}

class _MainTabsScreenState extends State<MainTabsScreen> {
  int _selectedIndex = 0;

  void _onSelectTab(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(onAllCategoriesTap: () => _onSelectTab(1)),
          BlocProvider(
            create: (context) => getIt<CategoryCubit>()..getCategories(),
            child: CategoriesScreen(),
          ),
          WishlistScreen(),
          ProfileScreen(userName: widget.userName),
        ],
      ),
      bottomNavigationBar: _EleganciaBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onSelectTab,
      ),
    );
  }
}

class _EleganciaBottomNavBar extends StatelessWidget {
  const _EleganciaBottomNavBar({
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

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
              final isSelected = index == selectedIndex;

              return Expanded(
                child: Semantics(
                  label: item.label,
                  selected: isSelected,
                  button: true,
                  child: InkWell(
                    onTap: () => onTap(index),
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
