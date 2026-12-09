import 'package:elegancia/features/auth/sign_up/ui/view/sign_up_screen.dart';
import 'package:elegancia/features/ecommerce/main_tabs/main_tabs_screen.dart';
import 'package:elegancia/features/ecommerce/tabs/categories/ui/view/categories_screen.dart';
import 'package:elegancia/features/ecommerce/tabs/home/ui/view/home_screen.dart';
import 'package:flutter/material.dart';

import '../../features/auth/login/ui/view/login_screen.dart';
import '../../features/ecommerce/tabs/profile/ui/view/profile_screen.dart';
import '../../features/ecommerce/tabs/wishlist/wishlist_screen.dart';

abstract final class AppRouter {
  static MaterialPageRoute get login =>
      MaterialPageRoute(builder: (context) => const LoginScreen());
  static MaterialPageRoute get signup =>
      MaterialPageRoute(builder: (context) => const SignUpScreen());
  static MaterialPageRoute get mainTabs =>
      MaterialPageRoute(builder: (context) => const MainTabsScreen());
  static MaterialPageRoute get home =>
      MaterialPageRoute(builder: (context) => const HomeScreen());
  static MaterialPageRoute get categories =>
      MaterialPageRoute(builder: (context) => const CategoriesScreen());
  static MaterialPageRoute get wishlist =>
      MaterialPageRoute(builder: (context) => const WishlistScreen());
  static MaterialPageRoute get profile =>
      MaterialPageRoute(builder: (context) => const ProfileScreen());
}
