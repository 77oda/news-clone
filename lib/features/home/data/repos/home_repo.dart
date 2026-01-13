import 'package:dartz/dartz.dart';
import 'package:news_app/core/networking/api_failures.dart';
import 'package:news_app/features/home/data/model/news_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, NewsModel>> fetchBanners();
  Future<Either<Failure, NewsModel>> fetchCategoryNews(String category);
  Future<Either<Failure, NewsModel>> fetchAllNews();
}
