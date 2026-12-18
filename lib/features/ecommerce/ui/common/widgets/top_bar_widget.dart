import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/assets/app_images.dart';
import '../../../../../core/assets/app_vectors.dart';
import '../../../../../core/routes/app_router.dart';

class TopBarWidget extends StatelessWidget {
  final double horizontalPadding;
  final double logoWidth;
  const TopBarWidget({
    super.key,
    required this.horizontalPadding,
    required this.logoWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            AppImages.appWordLogo,
            width: logoWidth,
            fit: BoxFit.contain,
          ),
          InkWell(
            onTap: () {
              Navigator.push(context, AppRouter.cart);
            },
            child: SvgPicture.asset(AppVectors.cart, width: 30, height: 30),
          ),
        ],
      ),
    );
  }
}
