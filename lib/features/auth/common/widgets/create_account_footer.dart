import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// A reusable auth footer prompt with a trailing underlined action link.
class CreateAccountFooter extends StatelessWidget {
  const CreateAccountFooter({
    super.key,
    required this.textTheme,
    required this.mainText,
    required this.pressedText,
    this.onPressed,
  });

  final TextTheme textTheme;
  final String mainText;
  final String pressedText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          '$mainText ',
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: onPressed ?? () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            child: Text(
              pressedText,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.onPrimary,
                decorationThickness: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
