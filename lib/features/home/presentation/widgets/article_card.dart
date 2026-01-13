import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/core/utils/app_router.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:shimmer/shimmer.dart';

class ArticleCard extends StatelessWidget {
  final Article article;

  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => GoRouter.of(
        context,
      ).push(AppRouter.newsDetailsScreen, extra: article),
      child: Container(
        width: 152,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: AppColors.darkGreyColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Article Image
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 130,
                  width: 130,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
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
                      /*************  ✨ Windsurf Command 🌟  *************/
                      errorWidget: (context, url, error) => const Image(
                        image: NetworkImage(
                          'https://static.vecteezy.com/system/resources/thumbnails/013/654/620/original/broadcast-news-intro-background-video.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Article Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title
                    Text(
                      article.title,
                      style: AppTextStyles.font9SemiBold,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // Read More Button
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.list_alt,
                            size: 14,
                            color: AppColors.wihteColor,
                          ),
                          SizedBox(width: 3),
                          Text('READ', style: AppTextStyles.font6SemiBold),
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
  }
}
