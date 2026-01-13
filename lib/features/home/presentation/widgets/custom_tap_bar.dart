import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/logic/categories_cubit/categories_cubit.dart';

class CustomTabBar extends StatelessWidget {
  final TabController? tabController;
  final ValueChanged<int>? onTabChanged;

  const CustomTabBar({super.key, this.tabController, this.onTabChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkGreyColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TabBar(
        controller: tabController,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
        labelPadding: const EdgeInsets.all(0),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white,
        labelStyle: AppTextStyles.font9Medium,
        unselectedLabelStyle: AppTextStyles.font9Regular,
        onTap: (index) {
          // استدعاء الـonTabChanged إذا وجد
          onTabChanged?.call(index);

          // أو استدعاء الـCubit مباشرة
          final categories = ['business', 'sports', 'technology', 'science'];
          if (index < categories.length) {
            context.read<CategoriesCubit>().fetchCategories(categories[index]);
          }
        },
        tabs: const [
          Tab(text: 'business'),
          Tab(text: 'sports'),
          Tab(text: 'technology'),
          Tab(text: 'science'),
        ],
      ),
    );
  }
}
