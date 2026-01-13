import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';

class HomeHeaderSection extends StatelessWidget {
  const HomeHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Daily News Starts Here',
              style: AppTextStyles.font18SemiBold,
            ),
            SizedBox(height: 5),
            Text('Welcome 👋', style: AppTextStyles.font12Regular),
          ],
        ),
        IconButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            GoRouter.of(context).go('/SearchScreen');
          },
          icon: Icon(Icons.search_outlined, color: AppColors.lightGreyColor),
          iconSize: 22,
        ),
      ],
    );
  }
}
