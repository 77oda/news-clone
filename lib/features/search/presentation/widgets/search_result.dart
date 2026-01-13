import 'package:flutter/material.dart';
import 'package:news_app/core/themes/app_colors.dart' show AppColors;
import 'package:news_app/core/themes/app_text_styles.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/logic/all_news_cubit/all_news_cubit.dart';
import 'package:news_app/features/home/presentation/widgets/vertical_articles_section.dart';
import 'package:news_app/features/search/logic/search_util.dart';

class SearchResult extends StatelessWidget {
  final String searchQuery;
  final AllNewsState state;

  const SearchResult({
    super.key,
    required this.searchQuery,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    if (state is AllNewsLoadingState) {
      return _buildLoadingShimmer();
    } else if (state is AllNewsErrorState) {
      return _buildErrorState(state as AllNewsErrorState);
    } else if (state is AllNewsSuccessState) {
      return _buildSearchResults(state as AllNewsSuccessState);
    } else {
      return _buildEmptyState();
    }
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      itemCount: 6,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.darkGreyColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                width: 140,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 10,
                            width: double.infinity,
                            color: Colors.grey[800],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 10,
                            width: 200,
                            color: Colors.grey[800],
                          ),
                        ],
                      ),
                      Container(height: 10, width: 80, color: Colors.grey[800]),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildErrorState(AllNewsErrorState errorState) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 60, color: AppColors.lightGreyColor),
          const SizedBox(height: 20),
          Text(
            'Error loading news',
            style: AppTextStyles.font9SemiBold.copyWith(
              color: AppColors.wihteColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            errorState.error,
            style: AppTextStyles.font12Regular.copyWith(
              color: AppColors.lightGreyColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(AllNewsSuccessState successState) {
    final List<Article> allArticles = successState.allnewsModel.articles;
    final List<Article> filteredArticles = SearchUtils.filterArticles(
      allArticles,
      searchQuery,
    );

    if (filteredArticles.isEmpty) {
      return _buildNoResults();
    }

    return ListView.builder(
      itemCount: filteredArticles.length,
      itemBuilder: (context, index) {
        return VerticalArticleCard(
          filteredArticles[index],
          // highlightQuery: searchQuery,
        );
      },
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 70,
            color: AppColors.lightGreyColor.withOpacity(0.6),
          ),
          const SizedBox(height: 20),
          Text(
            'No results found',
            style: AppTextStyles.font9SemiBold.copyWith(
              color: AppColors.wihteColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Try different keywords or check spelling',
            style: AppTextStyles.font12Regular.copyWith(
              color: AppColors.lightGreyColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Text(
        'Start typing to search',
        style: AppTextStyles.font9SemiBold.copyWith(
          color: AppColors.lightGreyColor,
        ),
      ),
    );
  }
}
