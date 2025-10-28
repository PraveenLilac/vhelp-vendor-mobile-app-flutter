part of 'category_bloc.dart';

@freezed
class CategoryEvent with _$CategoryEvent {
  const factory CategoryEvent.started() = _Started;

  const factory CategoryEvent.getCategoriesByVendor() = GetCategoriesByVendor;

  const factory CategoryEvent.clearCategories() = ClearCategories;
  const factory CategoryEvent.storeCategory({
    int? id,
    required String title,
  }) = StoreCategory;
  const factory CategoryEvent.getProducts({
    int? categoryId,
    bool? isRecommended,
    bool? isSpecialOffer,
    bool? isMostBooked,
    bool? isAddon,
    int? addonProductHeadId,
  }) = GetProducts;
  const factory CategoryEvent.getAddons({
    int? categoryId,
    bool? isRecommended,
    bool? isSpecialOffer,
    bool? isMostBooked,
    bool? isAddon,
    int? addonProductHeadId,
  }) = GetAddons;
  const factory CategoryEvent.setSelectedAddonIds({
    required List<int> ids,
  }) = SetSelectedAddonIds;
  const factory CategoryEvent.markOutOfStockProduct({
    required int productHeadId,
  }) = MarkOutOfStockProduct;

  const factory CategoryEvent.changeStatusProduct({
    required int productHeadId,
  }) = ChangeStatusProduct;
  const factory CategoryEvent.getAProduct({
    required int id,
  }) = GetAProduct;

  const factory CategoryEvent.storeProduct({
    required Map<String, dynamic> body,
  }) = StoreProduct;
  const factory CategoryEvent.selectedCategory({
    required int id,
  }) = SelectedCategory;
}
