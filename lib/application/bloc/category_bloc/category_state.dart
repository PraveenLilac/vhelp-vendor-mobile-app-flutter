part of 'category_bloc.dart';

@freezed
class CategoryState with _$CategoryState {
  const factory CategoryState({
    required CategoryStatus categoryStatus,
    required List<CategoryModel> categories,
    required List<CategoryModel> parentCategories,
    required List<CategoryModel> childCategories,
    String? errorMessage,
    String? currentServiceCode,
  }) = _CategoryState;

  factory CategoryState.initial() => const CategoryState(
        categoryStatus: CategoryStatus.initial,
        categories: [],
        parentCategories: [],
        childCategories: [],
      );
}
