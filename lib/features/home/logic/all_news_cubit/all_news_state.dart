part of 'all_news_cubit.dart';

abstract class AllNewsState extends Equatable {
  const AllNewsState();

  @override
  List<Object> get props => [];
}

final class AllNewsInitialState extends AllNewsState {}

class AllNewsLoadingState extends AllNewsState {}

class AllNewsSuccessState extends AllNewsState {
  final NewsModel allnewsModel;
  const AllNewsSuccessState(this.allnewsModel);
}

class AllNewsErrorState extends AllNewsState {
  final String error;
  const AllNewsErrorState(this.error);
}
