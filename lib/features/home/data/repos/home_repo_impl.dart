import 'package:dartz/dartz.dart';
import 'package:news_app/core/networking/api_endPoints.dart';
import 'package:news_app/core/networking/api_failures.dart';
import 'package:news_app/core/networking/api_service.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/data/repos/home_repo.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiService;

  HomeRepoImpl(this.apiService);

  @override
  Future<Either<Failure, NewsModel>> fetchBanners() async {
    try {
      final response = await apiService.getData(endPoint: ApiEndPoints.banners);
      return right(NewsModel.fromJson(response.data));
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (error) {
      return left(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, NewsModel>> fetchCategoryNews(String category) async {
    try {
      final response = await apiService.getData(
        endPoint: '${ApiEndPoints.categoris}&category=$category',
      );
      return right(NewsModel.fromJson(response.data));
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (error) {
      return left(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, NewsModel>> fetchAllNews() async {
    try {
      final response = await apiService.getData(endPoint: ApiEndPoints.allNews);
      return right(NewsModel.fromJson(response.data));
    } on DioException catch (error) {
      return left(ServerFailure.fromDioError(error));
    } catch (error) {
      return left(ServerFailure(error.toString()));
    }
  }
}
