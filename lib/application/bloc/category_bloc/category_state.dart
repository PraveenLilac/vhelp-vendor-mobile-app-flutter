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
    required List<ProductResponseModel> addons,
    required List<int> selectedAddonIds,
    required IsMarkingOutOfStock isMarkingOutOfStock,
    required IsChangeStatusProduct isChangeStatusProduct,
    required int? selectedCategoryId,
    String? errorMessage,
    String? currentServiceCode,
    ProductDetailResponseModel? selectedProduct,
    required IsProductDetailStatus productDetailStatus,
  }) = _CategoryState;

  factory CategoryState.initial() => const CategoryState(
        selectedCategoryId: null,
        isChangeStatusProduct: IsChangeStatusProduct.initial,
        categoryStatus: CategoryStatus.initial,
        isMarkingOutOfStock: IsMarkingOutOfStock.initial,
        errorMessage: null,
        currentServiceCode: null,
        categories: [],
        categoryStatusInner: CategoryStatusInner.initial,
        products: [],
        parentCategories: [],
        childCategories: [],
        productDetailStatus: IsProductDetailStatus.initial,
        addons: [],
        selectedAddonIds: [],
      );
}
