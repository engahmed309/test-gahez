// get_categories_state.dart
part of 'get_categories_cubit.dart';

@immutable
sealed class GetCategoriesState {
  const GetCategoriesState();
  List<Object> get props => [];
}

final class GetCategoriesInitial extends GetCategoriesState {}

class GetCategoriesLoading extends GetCategoriesState {
  const GetCategoriesLoading();
}

class GetCategoriesSuccessful extends GetCategoriesState {
  final GetCategoriesModel categories;

  const GetCategoriesSuccessful(this.categories);
}

class GetCategoriesFailed extends GetCategoriesState {
  final String message;
  const GetCategoriesFailed(this.message);
}
