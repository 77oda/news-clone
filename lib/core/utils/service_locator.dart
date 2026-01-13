import 'package:get_it/get_it.dart';
import 'package:news_app/core/networking/api_service.dart';
import 'package:news_app/features/home/data/repos/home_repo_impl.dart';
import 'package:news_app/features/home/logic/all_news_cubit/all_news_cubit.dart';
import 'package:news_app/features/home/logic/banners_cubit/banners_cubit.dart';
import 'package:news_app/features/home/logic/categories_cubit/categories_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  //api service
  final apiService = await ApiService.create();
  getIt.registerSingleton<ApiService>(apiService);

  getIt.registerLazySingleton<HomeRepoImpl>(
    () => HomeRepoImpl(getIt<ApiService>()),
  );

  getIt.registerFactory<BannersCubit>(
    () => BannersCubit(getIt<HomeRepoImpl>()),
  );

  getIt.registerFactory<CategoriesCubit>(
    () => CategoriesCubit(getIt<HomeRepoImpl>()),
  );

  getIt.registerFactory<AllNewsCubit>(
    () => AllNewsCubit(getIt<HomeRepoImpl>()),
  );
}
