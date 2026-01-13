import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';

class BackButtonHeader extends StatelessWidget {
  const BackButtonHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: IconButton(
        onPressed: () {
          context.go('/HomeScreen');
        },
        icon: Icon(
          Icons.arrow_circle_left_sharp,
          color: AppColors.lightGreyColor,
          size: 25,
        ),
      ),
    );
  }
}
