import 'dart:developer';

import 'package:elegancia/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../core/assets/app_images.dart';
import '../../core/di/di.dart';
import '../../core/routes/app_router.dart';
import '../../core/shared_pref/shared_pref_utils.dart';
import '../ecommerce/ui/main_tabs/main_tabs_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () async {
      if (!mounted) return;
      final token = await getIt<SharedPrefUtils>().getToken().then(
        (value) => value[0],
      );
      final name = await getIt<SharedPrefUtils>().getToken().then(
        (value) => value[1],
      );
      log(name.toString());
      if (!mounted) return;
      if (token != null && token.isNotEmpty) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => MainTabsScreen(userName: name!),
          ),
        );
      } else {
        Navigator.pushReplacement(context, AppRouter.login);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: Image.asset(AppImages.appLogo)),
    );
  }
}
