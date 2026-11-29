import 'package:elegancia/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../core/assets/app_images.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Center(child: Image.asset(AppImages.appLogo)),
    );
  }
}
