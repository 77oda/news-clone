import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';

class CustomSearchTextField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;

  const CustomSearchTextField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: AppColors.lightGreyColor,
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      style: AppTextStyles.font12Bold.copyWith(color: AppColors.wihteColor),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.darkGreyColor,
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
        hintText: 'Search news...',
        hintStyle: AppTextStyles.font9Medium.copyWith(
          color: AppColors.lightGreyColor,
        ),
        prefixIcon: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20,
            color: AppColors.lightGreyColor,
          ),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/HomeScreen');
            }
          },
        ),
        suffixIcon: Icon(Icons.search_rounded, color: AppColors.lightGreyColor),
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(12),
    );
  }
}
