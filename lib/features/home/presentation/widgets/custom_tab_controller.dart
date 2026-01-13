import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/logic/categories_cubit/categories_cubit.dart';
import 'package:news_app/features/home/presentation/widgets/article_section.dart';
import 'package:news_app/features/home/presentation/widgets/custom_tap_bar.dart';
import 'package:shimmer/shimmer.dart';

class CustomTabController extends StatelessWidget {
  const CustomTabController({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        return SizedBox(
          height: 320,
          child: DefaultTabController(
            length: 4,
            child: Column(
              children: [
                // Custom Tab Bar Container
                CustomTabBar(),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Latest News', style: AppTextStyles.font12Bold),
                  ],
                ),
                SizedBox(height: 12),
                // Tab Bar View Content
                Expanded(
                  child: Builder(
                    builder: (BuildContext context) {
                      if (state is CategoriesSuccessState) {
                        return TabBarView(
                          children: [
                            ArticlesSection(state: state),
                            ArticlesSection(state: state),
                            ArticlesSection(state: state),
                            ArticlesSection(state: state),
                          ],
                        );
                      } else if (state is CategoriesLoadingState) {
                        return _buildShimmerList();
                      } else if (state is CategoriesErrorState) {
                        return Center(
                          child: Text(
                            state.error,
                            style: AppTextStyles.font18SemiBold,
                          ),
                        );
                      } else {
                        return Container();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _buildShimmerList() {
  return ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 4, // 4 عناصر shimmer
    itemBuilder: (context, index) {
      return Container(
        width: 152,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Shimmer.fromColors(
          baseColor: AppColors.darkGreyColor,
          highlightColor: AppColors.greyColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 130,
                    width: 130,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 12,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Container(
                        height: 12,
                        width: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 3),
                            Container(
                              width: 40,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
