import 'package:flutter/material.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomRoundedContainer extends StatelessWidget {
  const BottomRoundedContainer({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: AppColors.scaffoldBgColor,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  article.description ?? '',
                  style: AppTextStyles.font12Regular.copyWith(
                    color: AppColors.wihteColor,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  article.content ?? '',
                  style: AppTextStyles.font12Regular.copyWith(
                    color: AppColors.wihteColor,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Source: ${article.source.name}',
                  style: AppTextStyles.font12Regular.copyWith(
                    color: AppColors.orangeColor,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Align(
                alignment: Alignment.center,
                child: IconButton(
                  onPressed: () async {
                    await openLink(article.url);
                  },
                  icon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Read more',
                        style: AppTextStyles.font10Regular.copyWith(
                          color: AppColors.orangeColor,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        Icons.open_in_new,
                        color: AppColors.orangeColor,
                        size: 15,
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

Future<void> openLink(String url) async {
  try {
    final uri = Uri.parse(url);
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  } catch (e) {
    print('Error opening link: $e');
  }
}
