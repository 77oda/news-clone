import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/presentation/widgets/vertical_articles_section.dart';

class AllNewsScreen extends StatelessWidget {
  final List<Article> articles;
  const AllNewsScreen({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/HomeScreen');
            }
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.lightGreyColor,
          ),
        ),
        title: Text('News Feed', style: AppTextStyles.font18SemiBold),
        backgroundColor: AppColors.darkGreyColor,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 35.0, vertical: 10.0),

        child: ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount: articles.length,
          itemBuilder: (context, index) {
            return VerticalArticleCard(articles[index]);
          },
        ),
      ),
    );
  }
}
