import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/core/utils/app_router.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/logic/all_news_cubit/all_news_cubit.dart';
import 'package:shimmer/shimmer.dart';

class VerticalArticlesSection extends StatelessWidget {
  const VerticalArticlesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllNewsCubit, AllNewsState>(
      builder: (context, state) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('News Feed', style: AppTextStyles.font12Bold),
                GestureDetector(
                  onTap: () {
                    if (state is AllNewsSuccessState) {
                      GoRouter.of(context).push(
                        AppRouter.allNewsScreen,
                        extra: state.allnewsModel.articles,
                      );
                    }
                  },
                  child: Text('View All', style: AppTextStyles.font10Regular),
                ),
              ],
            ),
            SizedBox(height: 12),
            SizedBox(
              // Adjust height as needed
              child: Builder(
                builder: (context) {
                  if (state is AllNewsLoadingState) {
                    return _buildVerticalShimmerList();
                  } else if (state is AllNewsErrorState) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 50.0),
                        child: Text(
                          state.error,
                          style: AppTextStyles.font18SemiBold,
                        ),
                      ),
                    );
                  } else if (state is AllNewsSuccessState) {
                    final limitedArticles =
                        state.allnewsModel.articles.length > 20
                        ? state.allnewsModel.articles.sublist(0, 20)
                        : state.allnewsModel.articles;

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemCount: limitedArticles.length,
                      itemBuilder: (context, index) {
                        return VerticalArticleCard(limitedArticles[index]);
                      },
                    );
                  } else {
                    return Center(child: Text('No data available'));
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class VerticalArticleCard extends StatelessWidget {
  final Article article;
  const VerticalArticleCard(this.article, {super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => GoRouter.of(
        context,
      ).push(AppRouter.newsDetailsScreen, extra: article),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        height: 100, // Smaller height as requested
        decoration: BoxDecoration(
          color: AppColors.darkGreyColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 100,
              width: 140,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl:
                      article.urlToImage ??
                      'https://static.vecteezy.com/system/resources/thumbnails/013/654/620/original/broadcast-news-intro-background-video.jpg',
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: AppColors.darkGreyColor,
                    highlightColor: AppColors.greyColor,
                    child: Container(color: AppColors.scaffoldBgColor),
                  ),
                  errorWidget: (context, url, error) => const Image(
                    image: NetworkImage(
                      'https://static.vecteezy.com/system/resources/thumbnails/013/654/620/original/broadcast-news-intro-background-video.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  bottom: 10,
                  left: 16,
                  right: 13,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Expanded(
                      child: Text(
                        article.title,
                        style: AppTextStyles.font9SemiBold,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    // Read More Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.list_alt,
                          size: 14,
                          color: AppColors.wihteColor,
                        ),
                        const SizedBox(width: 3),
                        Text('READ', style: AppTextStyles.font6SemiBold),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildVerticalShimmerList() {
  return ListView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    scrollDirection: Axis.vertical,
    itemCount: 5,
    itemBuilder: (context, index) {
      return Container(
        margin: const EdgeInsets.only(bottom: 15),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Shimmer.fromColors(
          baseColor: AppColors.darkGreyColor,
          highlightColor: AppColors.greyColor,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 140,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 10,
                    bottom: 10,
                    left: 16,
                    right: 13,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 12,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 12,
                            width: 200,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 12,
                            width: 150,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 3),
                      Row(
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
