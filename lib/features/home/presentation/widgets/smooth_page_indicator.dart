import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/themes/app_colors.dart';

class SmoothPageIndicator extends StatelessWidget {
  const SmoothPageIndicator({
    super.key,
    required List<String> imageUrls,
    required CarouselSliderController controller,
    required int currentIndex,
    required int count,
  }) : _imageUrls = imageUrls,
       _controller = controller,
       _currentIndex = currentIndex;

  final List<String> _imageUrls;
  final CarouselSliderController _controller;
  final int _currentIndex;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _imageUrls.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: Container(
                width: 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 3.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentIndex == entry.key
                      ? AppColors.greenColor
                      : AppColors.greyColor,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
