import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/themes/app_colors.dart';
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/logic/all_news_cubit/all_news_cubit.dart';
import 'package:news_app/features/search/presentation/widgets/custom_search_text_field.dart';
import 'package:news_app/features/search/presentation/widgets/search_result.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  String _searchQuery = '';

  bool get wantKeepAlive => true; // هذا السطر يجعل الشاشة تحتفظ بحالتها

  @override
  void initState() {
    super.initState();
    // تحقق مما إذا كانت البيانات قد جُلبَت مسبقاً
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final allNewsCubit = context.read<AllNewsCubit>();
      if (allNewsCubit.state is! AllNewsSuccessState) {
        allNewsCubit.fetchAllNews();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              CustomSearchTextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.trim();
                  });
                },
                onClear: () {
                  setState(() {
                    _searchQuery = '';
                    _searchController.clear();
                  });
                },
              ),

              const SizedBox(height: 20),

              // Search results title
              if (_searchQuery.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Text(
                    'Search results for "$_searchQuery"',
                    style: AppTextStyles.font12Bold.copyWith(
                      color: AppColors.wihteColor,
                    ),
                  ),
                ),

              // Search Results or Initial state
              Expanded(
                child: _searchQuery.isEmpty
                    ? _buildInitialState()
                    : BlocBuilder<AllNewsCubit, AllNewsState>(
                        builder: (context, state) {
                          return SearchResult(
                            searchQuery: _searchQuery,
                            state: state,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInitialState() {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_rounded,
            size: 80,
            color: AppColors.lightGreyColor.withOpacity(0.5),
          ),
          const SizedBox(height: 20),
          Text(
            'Search for news articles',
            style: AppTextStyles.font9SemiBold.copyWith(
              color: AppColors.lightGreyColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Type keywords, titles, or topics to find news',
            style: AppTextStyles.font12Regular.copyWith(
              color: AppColors.lightGreyColor.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
