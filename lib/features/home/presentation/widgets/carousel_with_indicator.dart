import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/core/utils/app_router.dart';
import 'package:news_app/features/home/logic/banners_cubit/banners_cubit.dart';
import 'package:news_app/features/home/logic/banners_cubit/banners_state.dart';
import 'package:news_app/features/home/presentation/widgets/smooth_page_indicator.dart';
import 'package:shimmer/shimmer.dart';

class CarouselWithIndicator extends StatefulWidget {
  const CarouselWithIndicator({super.key});

  @override
  State<CarouselWithIndicator> createState() => _RoundedCarouselSliderState();
}

class _RoundedCarouselSliderState extends State<CarouselWithIndicator> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BannersCubit, BannersState>(
      builder: (context, state) {
        if (state is BannersLoadingState) {
          return SizedBox(
            height: 141.0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24.0),
              child: Shimmer.fromColors(
                baseColor: AppColors.darkGreyColor,
                highlightColor: AppColors.greyColor,
                child: Container(color: AppColors.scaffoldBgColor),
              ),
            ),
          );
        } else if (state is BannersErrorState) {
          return Center(
            child: Text(state.error, style: AppTextStyles.font18SemiBold),
          );
        } else if (state is BannersSuccessState) {
          final banners = state.bannersModel.articles;

          return Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // Carousel Slider
              CarouselSlider(
                // carouselController: _controller,
                options: CarouselOptions(
                  height: 141.0,
                  viewportFraction: 1,
                  initialPage: 0,
                  enableInfiniteScroll: true,
                  reverse: false,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  autoPlayAnimationDuration: const Duration(milliseconds: 1200),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.2,
                  scrollDirection: Axis.horizontal,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                ),
                items: banners.map((url) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        child: GestureDetector(
                          onTap: () => GoRouter.of(context).push(
                            AppRouter.newsDetailsScreen,
                            extra: banners[_currentIndex],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: CachedNetworkImage(
                              imageUrl:
                                  url.urlToImage ??
                                  'https://tse3.mm.bing.net/th?id=OIF.V00HM%2bxo99B7pE6x33PJDQ&pid=Api&P=0&h=220',
                              fit: BoxFit.cover,

                              placeholder: (context, url) => Shimmer.fromColors(
                                baseColor: AppColors.darkGreyColor,
                                highlightColor: AppColors.greyColor,
                                child: Container(
                                  color: AppColors.scaffoldBgColor,
                                ),
                              ),
                              /*************  ✨ Windsurf Command 🌟  *************/
                              errorWidget: (context, url, error) => const Image(
                                image: NetworkImage(
                                  'https://tse3.mm.bing.net/th?id=OIF.V00HM%2bxo99B7pE6x33PJDQ&pid=Api&P=0&h=220',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),

              SmoothPageIndicator(
                imageUrls: banners.map((e) => e.urlToImage ?? '').toList(),
                controller: _controller,
                currentIndex: _currentIndex,
                count: state.bannersModel.articles.length,
              ),
            ],
          );
        } else {
          return Container(
            height: 141,
            margin: EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.grey[100],
            ),
          );
        }
      },
    );
  }
}
