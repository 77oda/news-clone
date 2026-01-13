import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/news_item_details/presentation/widgets/back_button.dart';
import 'package:news_app/features/news_item_details/presentation/widgets/bottom_rounded_container.dart';
import 'package:news_app/features/news_item_details/presentation/widgets/gradient_overlay_container.dart';
import 'package:shimmer/shimmer.dart';

class NewsItemDetailsScreen extends StatelessWidget {
  const NewsItemDetailsScreen({super.key, required this.article});
  final Article article;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkGreyColor,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 500,
              child: Stack(
                children: [
                  CachedNetworkImage(
                    height: double.infinity,
                    width: double.infinity,
                    fit: BoxFit.fill,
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
                    imageUrl:
                        article.urlToImage ??
                        'https://static.vecteezy.com/system/resources/thumbnails/013/654/620/original/broadcast-news-intro-background-video.jpg',
                  ),

                  BackButtonHeader(),
                  GradientOverlayContainer(article: article),
                ],
              ),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: BottomRoundedContainer(article: article),
          ),
        ],
      ),
    );
  }
}
