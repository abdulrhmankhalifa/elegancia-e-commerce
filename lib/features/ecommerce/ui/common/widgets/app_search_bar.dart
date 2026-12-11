import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/assets/app_vectors.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_theme.dart';

/// A reusable outlined search input bar styled with the Elegancia design system.
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    required this.hintText,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
  });

  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTheme.lightTheme.textTheme;
    const borderRadius = BorderRadius.all(Radius.circular(12));

    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      readOnly: readOnly,
      textInputAction: TextInputAction.search,
      cursorColor: AppColors.onPrimary,
      style: textTheme.bodyMedium?.copyWith(color: AppColors.onPrimary),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.secondary),
        filled: true,
        fillColor: AppColors.inputFill.withValues(alpha: 0.55),
        prefixIcon: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: SvgPicture.asset(AppVectors.search, fit: BoxFit.contain),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 44,
          maxWidth: 44,
          minHeight: 44,
          maxHeight: 44,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: AppColors.onPrimary.withValues(alpha: 0.55),
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: AppColors.onPrimary.withValues(alpha: 0.55),
            width: 1,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: AppColors.onPrimary, width: 1.3),
        ),
      ),
    );
  }
}
