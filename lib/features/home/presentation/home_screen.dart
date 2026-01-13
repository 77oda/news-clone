import 'package:flutter/material.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/presentation/widgets/carousel_with_indicator.dart';
import 'package:news_app/features/home/presentation/widgets/custom_tab_controller.dart';
import 'package:news_app/features/home/presentation/widgets/home_header_section.dart';
import 'package:news_app/features/home/presentation/widgets/vertical_articles_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35.0, vertical: 10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeHeaderSection(),
                SizedBox(height: 25),
                CarouselWithIndicator(),
                SizedBox(height: 25),
                CustomTabController(),
                SizedBox(height: 16),
                VerticalArticlesSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
