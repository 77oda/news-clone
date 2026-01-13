import 'package:news_app/features/home/data/model/news_model.dart';

class SearchUtils {
  static List<Article> filterArticles(List<Article> articles, String query) {
    if (query.isEmpty) return [];

    final String lowercaseQuery = query.toLowerCase();

    return articles.where((article) {
      return _matchesQuery(article.title, lowercaseQuery) ||
          _matchesQuery(article.description ?? '', lowercaseQuery) ||
          _matchesQuery(article.content ?? '', lowercaseQuery) ||
          _matchesQuery(article.author ?? '', lowercaseQuery);
    }).toList();
  }

  static bool _matchesQuery(String text, String query) {
    return text.toLowerCase().contains(query);
  }
}
