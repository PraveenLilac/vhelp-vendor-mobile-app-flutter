import 'register_model.dart';

class VendorRegistrationResponseModel {
  final int errorcode;
  final String errormessage;
  final VendorServiceProviderModel? data;

  VendorRegistrationResponseModel({
    required this.errorcode,
    required this.errormessage,
    this.data,
  });

  factory VendorRegistrationResponseModel.fromJson(Map<String, dynamic> json) {
    return VendorRegistrationResponseModel(
      errorcode: json['errorcode'] ?? 0,
      errormessage: json['errormessage'] ?? '',
      data: json['data'] != null
          ? VendorServiceProviderModel.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'errorcode': errorcode,
      'errormessage': errormessage,
      'data': data?.toJson(),
    };
  }

  bool get isSuccess => errorcode == 0;
}

class VendorServiceProviderModel {
  final int id;
  final String type;
  final String vendorType;
  final String vendorName;
  final String serviceId;
  final String categoryId;
  final String ownerName;
  final String regMobileNo;
  final String? email;
  final String? altMobileNo;
  final String cityId;
  final String latitude;
  final String longitude;
  final int isChauffeurLicense;
  final String? createdBy;
  final String vendorCode;
  final String userId;
  final String updatedAt;
  final String createdAt;
  final String? logo;
  final String? updatedBy;
  final double avgRating;
  final String? logoUrl;
  final String? formattedCreatedAt;
  final dynamic timeSlots;
  final String? appCoverImageUrl;
  final String? webCoverImageUrl;
  final VendorServiceModel? service;

  VendorServiceProviderModel({
    required this.id,
    required this.type,
    required this.vendorType,
    required this.vendorName,
    required this.serviceId,
    required this.categoryId,
    required this.ownerName,
    required this.regMobileNo,
    this.email,
    this.altMobileNo,
    required this.cityId,
    required this.latitude,
    required this.longitude,
    required this.isChauffeurLicense,
    this.createdBy,
    required this.vendorCode,
    required this.userId,
    required this.updatedAt,
    required this.createdAt,
    this.logo,
    this.updatedBy,
    required this.avgRating,
    this.logoUrl,
    this.formattedCreatedAt,
    this.timeSlots,
    this.appCoverImageUrl,
    this.webCoverImageUrl,
    this.service,
  });

  factory VendorServiceProviderModel.fromJson(Map<String, dynamic> json) {
    return VendorServiceProviderModel(
      id: json['id'],
      type: json['type'],
      vendorType: json['vendor_type'],
      vendorName: json['vendor_name'],
      serviceId: json['service_id'],
      categoryId: json['category_id'],
      ownerName: json['owner_name'],
      regMobileNo: json['reg_mobile_no'],
      email: json['email'],
      altMobileNo: json['alt_mobile_no'],
      cityId: json['city_id'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      isChauffeurLicense: json['is_chauffeur_license'],
      createdBy: json['created_by']?.toString(),
      vendorCode: json['vendor_code'],
      userId: json['user_id'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      logo: json['logo'],
      updatedBy: json['updated_by']?.toString(),
      avgRating: (json['avg_rating'] ?? 0).toDouble(),
      logoUrl: json['logo_url'],
      formattedCreatedAt: json['formatted_created_at'],
      timeSlots: json['time_slots'],
      appCoverImageUrl: json['app_cover_image_url'],
      webCoverImageUrl: json['web_cover_image_url'],
      service: json['service'] != null
          ? VendorServiceModel.fromJson(json['service'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'vendor_type': vendorType,
      'vendor_name': vendorName,
      'service_id': serviceId,
      'category_id': categoryId,
      'owner_name': ownerName,
      'reg_mobile_no': regMobileNo,
      'email': email,
      'alt_mobile_no': altMobileNo,
      'city_id': cityId,
      'latitude': latitude,
      'longitude': longitude,
      'is_chauffeur_license': isChauffeurLicense,
      'created_by': createdBy,
      'vendor_code': vendorCode,
      'user_id': userId,
      'updated_at': updatedAt,
      'created_at': createdAt,
      'logo': logo,
      'updated_by': updatedBy,
      'avg_rating': avgRating,
      'logo_url': logoUrl,
      'formatted_created_at': formattedCreatedAt,
      'time_slots': timeSlots,
      'app_cover_image_url': appCoverImageUrl,
      'web_cover_image_url': webCoverImageUrl,
      'service': service?.toJson(),
    };
  }
}

class VendorServiceModel {
  final int id;
  final String title;
  final String slug;
  final String flowCode;
  final String icon;
  final String imageAlt;
  final String platformFee;
  final String urlSlug;
  final int isProduct;
  final int showInFirstSix;
  final int isContentSettings;
  final int status;
  final int createdBy;
  final int updatedBy;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final String imageUrl;
  final String formattedCreatedAt;

  VendorServiceModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.flowCode,
    required this.icon,
    required this.imageAlt,
    required this.platformFee,
    required this.urlSlug,
    required this.isProduct,
    required this.showInFirstSix,
    required this.isContentSettings,
    required this.status,
    required this.createdBy,
    required this.updatedBy,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.formattedCreatedAt,
  });

  factory VendorServiceModel.fromJson(Map<String, dynamic> json) {
    return VendorServiceModel(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      flowCode: json['flow_code'],
      icon: json['icon'],
      imageAlt: json['image_alt'],
      platformFee: json['platform_fee'],
      urlSlug: json['url_slug'],
      isProduct: json['is_product'],
      showInFirstSix: json['show_in_first_six'],
      isContentSettings: json['is_content_settings'],
      status: json['status'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      imageUrl: json['image_url'],
      formattedCreatedAt: json['formatted_created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'slug': slug,
      'flow_code': flowCode,
      'icon': icon,
      'image_alt': imageAlt,
      'platform_fee': platformFee,
      'url_slug': urlSlug,
      'is_product': isProduct,
      'show_in_first_six': showInFirstSix,
      'is_content_settings': isContentSettings,
      'status': status,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'deleted_at': deletedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'image_url': imageUrl,
      'formatted_created_at': formattedCreatedAt,
    };
  }
}
