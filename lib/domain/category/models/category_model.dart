import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
class CategoryResponseModel with _$CategoryResponseModel {
  const factory CategoryResponseModel({
    required int errorcode,
    required String errormessage,
    required List<CategoryModel> data,
  }) = _CategoryResponseModel;

  factory CategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseModelFromJson(json);
}

extension CategoryResponseModelX on CategoryResponseModel {
  bool get isSuccess => errorcode == 0;
}

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required int id,
    required String title,
    @JsonKey(name: 'service_id') required int serviceId,
    String? type,
    @JsonKey(name: 'url_slug') required String urlSlug,
    @JsonKey(name: 'vendor_id') int? vendorId,
    @JsonKey(name: 'is_parent') required int isParent,
    @JsonKey(name: 'parent_id') int? parentId,
    @JsonKey(name: 'app_icon') String? appIcon,
    @JsonKey(name: 'web_icon') String? webIcon,
    @JsonKey(name: 'image_alt') String? imageAlt,
    @JsonKey(name: 'show_in_first_six') required int showInFirstSix,
    @JsonKey(name: 'is_admin_approved') required int isAdminApproved,
    @JsonKey(name: 'is_system_default') required int isSystemDefault,
    @JsonKey(name: 'min_cart_value') required int minCartValue,
    required int status,
    @JsonKey(name: 'created_by') required int createdBy,
    @JsonKey(name: 'updated_by') required int updatedBy,
    @JsonKey(name: 'deleted_at') String? deletedAt,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
    @JsonKey(name: 'app_icon_url') String? appIconUrl,
    @JsonKey(name: 'web_icon_url') String? webIconUrl,
    @JsonKey(name: 'formatted_created_at') required String formattedCreatedAt,
    @JsonKey(name: 'banner_image') String? bannerImage,
    @JsonKey(name: 'icon_image') String? iconImage,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
}

extension CategoryModelX on CategoryModel {
  bool get isActive => status == 1;
  bool get isParentCategory => isParent == 1;
  bool get isApproved => isAdminApproved == 1;
  bool get showInFirstSixCategories => showInFirstSix == 1;
  
  String get displayImage => appIconUrl ?? webIconUrl ?? bannerImage ?? iconImage ?? '';
  String get displayTitle => title.isNotEmpty ? title : 'Unnamed Category';
}
