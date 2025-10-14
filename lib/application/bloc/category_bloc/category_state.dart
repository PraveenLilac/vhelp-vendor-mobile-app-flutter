part of 'category_bloc.dart';

@freezed
class CategoryState with _$CategoryState {
  const factory CategoryState({
    required CategoryStatus categoryStatus,
    required CategoryStatusInner categoryStatusInner,
    required List<CategoryModel> categories,
    required List<CategoryModel> parentCategories,
    required List<CategoryModel> childCategories,
    required List<ProductResponseModel> products,
    String? errorMessage,
    String? currentServiceCode,
  }) = _CategoryState;

  factory CategoryState.initial() => const CategoryState(
        categoryStatus: CategoryStatus.initial,
        categories: [],
        categoryStatusInner: CategoryStatusInner.initial,
        products: [],
        parentCategories: [],
        childCategories: [],
      );
}
