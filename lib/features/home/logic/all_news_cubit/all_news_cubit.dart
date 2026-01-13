import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/data/repos/home_repo.dart';
part 'all_news_state.dart';

class AllNewsCubit extends Cubit<AllNewsState> {
  AllNewsCubit(this.homeRepo) : super(AllNewsInitialState());
  final HomeRepo homeRepo;

  List<Article> allArticles = [];

  Future<void> fetchAllNews() async {
    emit(AllNewsLoadingState());
    final result = await homeRepo.fetchAllNews();
    result.fold((failure) => emit(AllNewsErrorState(failure.errMessage)), (
      allnews,
    ) {
      allArticles = allnews.articles;
      emit(AllNewsSuccessState(allnews));
    });
  }
}
