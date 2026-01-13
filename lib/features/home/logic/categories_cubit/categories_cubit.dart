import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/home/data/model/news_model.dart';
import 'package:news_app/features/home/data/repos/home_repo.dart';
part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this.homeRepo) : super(CategoriesInitialState());
  final HomeRepo homeRepo;

  Future<void> fetchCategories(String category) async {
    emit(CategoriesLoadingState());
    final result = await homeRepo.fetchCategoryNews(category);

    result.fold(
      (failure) => emit(CategoriesErrorState(failure.errMessage)),
      (categories) => emit(CategoriesSuccessState(categories)),
    );
  }
}
