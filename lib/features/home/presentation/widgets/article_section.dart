import 'package:flutter/material.dart';
import 'package:news_app/features/home/logic/categories_cubit/categories_cubit.dart';

import 'package:news_app/features/home/presentation/widgets/article_card.dart';

class ArticlesSection extends StatelessWidget {
  const ArticlesSection({super.key, required this.state});
  final CategoriesSuccessState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 220, // Adjust height as needed
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: state.categoriesModel.articles.length,
            itemBuilder: (context, index) {
              return ArticleCard(
                article: state.categoriesModel.articles[index],
              );
            },
          ),
        ),
      ],
    );
  }
}
