import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class BuildHeaderWidget extends StatelessWidget {
  final double horizontalPadding;
  final TextTheme textTheme;
  final String headerName;

  const BuildHeaderWidget({
    super.key,
    required this.horizontalPadding,
    required this.textTheme,
    required this.headerName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(2, 6, 8, 6),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: AppColors.onPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  headerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1.2, color: AppColors.onPrimary),
        ],
      ),
    );
  }
}
