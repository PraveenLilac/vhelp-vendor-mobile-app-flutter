class CategoryResponseModel {
  final int? errorcode;
  final String? errormessage;
  final List<CategoryModel>? data;

  CategoryResponseModel({
     this.errorcode,
     this.errormessage,
     this.data,
  });

  bool get isSuccess => errorcode == 0;

  factory CategoryResponseModel.fromJson(Map<String, dynamic> json) {
    return CategoryResponseModel(
      errorcode: json['errorcode'] ?? -1,
      errormessage: json['errormessage'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'errorcode': errorcode,
      'errormessage': errormessage,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class CategoryModel {
  final int? id;
  final String? title;
  final int? serviceId;
  final String? type;
  final String? urlSlug;
  final int? vendorId;
  final int? isParent;
  final int? parentId;
  final String? appIcon;
  final String? webIcon;
  final String? imageAlt;
  final int? showInFirstSix;
  final int? isAdminApproved;
  final int? isSystemDefault;
  final int? minCartValue;
  final int? status;
  final int? createdBy;
  final int? updatedBy;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? appIconUrl;
  final String? webIconUrl;
  final String? formattedCreatedAt;
  final String? bannerImage;
  final String? iconImage;

  CategoryModel({
     this.id,
     this.title,
     this.serviceId,
    this.type,
     this.urlSlug,
    this.vendorId,
     this.isParent,
    this.parentId,
    this.appIcon,
    this.webIcon,
    this.imageAlt,
     this.showInFirstSix,
     this.isAdminApproved,
     this.isSystemDefault,
     this.minCartValue,
     this.status,
     this.createdBy,
     this.updatedBy,
    this.deletedAt,
     this.createdAt,
     this.updatedAt,
    this.appIconUrl,
    this.webIconUrl,
     this.formattedCreatedAt,
    this.bannerImage,
    this.iconImage,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      serviceId: json['service_id'] ?? 0,
      type: json['type'],
      urlSlug: json['url_slug'] ?? '',
      vendorId: json['vendor_id'],
      isParent: json['is_parent'] ?? 0,
      parentId: json['parent_id'],
      appIcon: json['app_icon'],
      webIcon: json['web_icon'],
      imageAlt: json['image_alt'],
      showInFirstSix: json['show_in_first_six'] ?? 0,
      isAdminApproved: json['is_admin_approved'] is bool
          ? (json['is_admin_approved'] ? 1 : 0)
          : (json['is_admin_approved'] ?? 0),
      isSystemDefault: json['is_system_default'] ?? 0,
      minCartValue: json['min_cart_value'] ?? 0,
      status: json['status'] ?? 0,
      createdBy: json['created_by'] ?? 0,
      updatedBy: json['updated_by'] ?? 0,
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      appIconUrl: json['app_icon_url'],
      webIconUrl: json['web_icon_url'],
      formattedCreatedAt: json['formatted_created_at'] ?? '',
      bannerImage: json['banner_image'],
      iconImage: json['icon_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'service_id': serviceId,
      'type': type,
      'url_slug': urlSlug,
      'vendor_id': vendorId,
      'is_parent': isParent,
      'parent_id': parentId,
      'app_icon': appIcon,
      'web_icon': webIcon,
      'image_alt': imageAlt,
      'show_in_first_six': showInFirstSix,
      'is_admin_approved': isAdminApproved,
      'is_system_default': isSystemDefault,
      'min_cart_value': minCartValue,
      'status': status,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'deleted_at': deletedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'app_icon_url': appIconUrl,
      'web_icon_url': webIconUrl,
      'formatted_created_at': formattedCreatedAt,
      'banner_image': bannerImage,
      'icon_image': iconImage,
    };
  }

  // ---------- Computed helpers ----------
  bool get isActive => status == 1;
  bool get isParentCategory => isParent == 1;
  bool get isApproved => isAdminApproved == 1;
  bool get showInFirstSixCategories => showInFirstSix == 1;

  String get displayImage =>
      appIconUrl ?? webIconUrl ?? bannerImage ?? iconImage ?? '';

  String? get displayTitle => title!.isNotEmpty ? title : 'Unnamed Category';
}
