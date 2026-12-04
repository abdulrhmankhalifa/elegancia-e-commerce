import 'package:elegancia/features/auth/sign_up/ui/view/sign_up_screen.dart';
import 'package:elegancia/features/ecommerce/main_tabs/main_tabs_screen.dart';
import 'package:flutter/material.dart';

import '../../features/auth/login/ui/view/login_screen.dart';

abstract final class AppRouter {
  static MaterialPageRoute get login =>
      MaterialPageRoute(builder: (context) => const LoginScreen());
  static MaterialPageRoute get signup =>
      MaterialPageRoute(builder: (context) => const SignUpScreen());
  static MaterialPageRoute get mainTabs =>
      MaterialPageRoute(builder: (context) => const MainTabsScreen());
}
