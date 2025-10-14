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
}
