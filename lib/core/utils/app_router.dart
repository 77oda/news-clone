import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/utils/service_locator.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/logic/all_news_cubit/all_news_cubit.dart';
import 'package:news_app/features/home/logic/banners_cubit/banners_cubit.dart';
import 'package:news_app/features/home/logic/categories_cubit/categories_cubit.dart';
import 'package:news_app/features/home/presentation/all_news_screen.dart';
import 'package:news_app/features/home/presentation/home_screen.dart';
import 'package:news_app/features/news_item_details/presentation/news_item_details_screen.dart';
import 'package:news_app/features/search/presentation/search_screen.dart';

abstract class AppRouter {
  static const homeScreen = '/HomeScreen';
  static const newsDetailsScreen = '/NewsDetailsScreen';
  static const searchScreen = '/SearchScreen';
  static const allNewsScreen = '/AllNewsScreen';

  static final router = GoRouter(
    initialLocation: homeScreen,
    routes: [
      GoRoute(
        path: homeScreen,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => getIt<BannersCubit>()..fetchBanners(),
            ),
            BlocProvider(
              create: (context) =>
                  getIt<CategoriesCubit>()..fetchCategories("business"),
            ),
            BlocProvider(
              create: (context) => getIt<AllNewsCubit>()..fetchAllNews(),
            ),
          ],
          child: HomeScreen(),
        ),
      ),
      GoRoute(
        path: newsDetailsScreen,
        builder: (context, state) =>
            NewsItemDetailsScreen(article: state.extra as Article),
      ),

      /*************  ✨ Windsurf Command 🌟  *************/
      GoRoute(
        path: allNewsScreen,
        builder: (context, state) {
          final List<Article> articles = state.extra as List<Article>;
          return AllNewsScreen(articles: articles);
        },
      ),

      /*******  b8a59f0e-2367-40a9-9272-b597ff8e7796  *******/
      GoRoute(
        path: searchScreen,
        builder: (context, state) => BlocProvider.value(
          value: getIt<AllNewsCubit>(),
          child: const SearchScreen(),
        ),
      ),
    ],
  );
}
