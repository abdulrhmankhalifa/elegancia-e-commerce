import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'No Api For Favorites Screen',
          style: AppTheme.lightTheme.textTheme.titleLarge,
        ),
        centerTitle: true,
      ),
    );
  }
}
