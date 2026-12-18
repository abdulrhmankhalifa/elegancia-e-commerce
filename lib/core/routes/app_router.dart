import 'package:elegancia/features/auth/sign_up/ui/view/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/login/ui/view/login_screen.dart';
import '../../features/cart/ui/view/cart_screen.dart';
import '../../features/cart/ui/view_model/cart_cubit.dart';
import '../../features/ecommerce/ui/tabs/categories/ui/view/categories_screen.dart';
import '../../features/ecommerce/ui/tabs/home/ui/view/home_screen.dart';
import '../../features/ecommerce/ui/tabs/wishlist/wishlist_screen.dart';
import '../di/di.dart';

abstract final class AppRouter {
  static MaterialPageRoute get login =>
      MaterialPageRoute(builder: (context) => const LoginScreen());
  static MaterialPageRoute get signup =>
      MaterialPageRoute(builder: (context) => const SignUpScreen());
  static MaterialPageRoute get home =>
      MaterialPageRoute(builder: (context) => const HomeScreen());
  static MaterialPageRoute get categories =>
      MaterialPageRoute(builder: (context) => const CategoriesScreen());
  static MaterialPageRoute get wishlist =>
      MaterialPageRoute(builder: (context) => const WishlistScreen());
  static MaterialPageRoute get cart => MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (context) => getIt<CartCubit>(),
      child: CartScreen(),
    ),
  );
}
