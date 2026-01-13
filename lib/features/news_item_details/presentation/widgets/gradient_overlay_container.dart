import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/data/model/news_model.dart';

class GradientOverlayContainer extends StatelessWidget {
  const GradientOverlayContainer({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat(
      'MMM dd, yyyy',
    ).format(DateTime.parse(article.publishedAt.toString()));
    return IgnorePointer(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.transparent,
              Colors.transparent,
              AppColors.darkGreyColor.withOpacity(0.88),
              AppColors.darkGreyColor,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(article.title, style: AppTextStyles.font23Bold),
            SizedBox(height: 7),
            Row(
              spacing: 3,
              children: [
                Text('By', style: AppTextStyles.font10Bold),
                Text(
                  article.author ?? 'Unknown Author',
                  style: AppTextStyles.font10Bold.copyWith(
                    color: AppColors.orangeColor,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Divider(color: AppColors.lightGreyColor, thickness: 0.5),
            ),
            Text(
              formattedDate,
              style: AppTextStyles.font10Regular.copyWith(
                color: AppColors.wihteColor,
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
