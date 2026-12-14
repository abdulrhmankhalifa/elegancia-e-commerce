import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../core/assets/app_images.dart';
import '../../../../../../../core/routes/app_router.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../core/theme/app_theme.dart';
import '../../../../../../common/widgets/primary_button.dart';

class ProfileScreen extends StatelessWidget {
  final String userName;
  const ProfileScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    final textTheme = AppTheme.lightTheme.textTheme;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(AppImages.appWordLogo, width: width * 0.3),
              SizedBox(height: height * 0.013),
              Text('Welcome, $userName', style: textTheme.displayMedium),
              SizedBox(height: height * 0.15),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [
                      PrimaryButton(
                        label: 'ABOUT US',
                        onPressed: () {},
                        foregroundColor: AppColors.primary,
                      ),
                      SizedBox(height: height * 0.0411),
                      PrimaryButton(
                        label: 'HELP',
                        onPressed: () {},
                        foregroundColor: AppColors.primary,
                      ),
                      SizedBox(height: height * 0.0411),
                      PrimaryButton(
                        label: 'CONTACT US',
                        onPressed: () {},
                        foregroundColor: AppColors.primary,
                      ),
                      SizedBox(height: height * 0.0411),
                      PrimaryButton(
                        label: 'UPDATE YOUR INFORMATION',
                        onPressed: () {},
                        foregroundColor: AppColors.primary,
                      ),
                      SizedBox(height: height * 0.0411),
                      PrimaryButton(
                        label: 'SIGN-OUT',
                        onPressed: () async {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.clear();
                          if (!context.mounted) return;
                          Navigator.pushAndRemoveUntil(
                            context,
                            AppRouter.login,
                            (route) => false,
                          );
                        },
                        backgroundColor: AppColors.tertiary,
                        foregroundColor: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
