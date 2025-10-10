class KycInfo {
  final int? id;
  final int? vendorId;
  final String? bankName;
  final String? bankAccountNo;
  final String? bankIfscCode;
  final String? bankSwiftCode;
  final String? tradeLicense;
  final String? tradeLicenseImage;
  final int? createdBy;
  final int? updatedBy;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? tradeLicenseImageUrl;

  KycInfo({
    this.id,
    this.vendorId,
    this.bankName,
    this.bankAccountNo,
    this.bankIfscCode,
    this.bankSwiftCode,
    this.tradeLicense,
    this.tradeLicenseImage,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.tradeLicenseImageUrl,
  });

  factory KycInfo.fromJson(Map<String, dynamic> json) => KycInfo(
        id: json['id'] as int,
        vendorId: (json['vendor_id'] as num).toInt(),
        bankName: json['bank_name'] as String?,
        bankAccountNo: json['bank_account_no'] as String?,
        bankIfscCode: json['bank_ifsc_code'] as String?,
        bankSwiftCode: json['bank_swift_code'] as String?,
        tradeLicense: json['trade_license'] as String?,
        tradeLicenseImage: json['trade_license_image'] as String?,
        createdBy: json['created_by'] as int?,
        updatedBy: json['updated_by'] as int?,
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        tradeLicenseImageUrl: json['trade_license_image_url'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'vendor_id': vendorId,
        'bank_name': bankName,
        'bank_account_no': bankAccountNo,
        'bank_ifsc_code': bankIfscCode,
        'bank_swift_code': bankSwiftCode,
        'trade_license': tradeLicense,
        'trade_license_image': tradeLicenseImage,
        'created_by': createdBy,
        'updated_by': updatedBy,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'trade_license_image_url': tradeLicenseImageUrl,
      };
}

class VendorUser {
  final int? id;
  final String? customerCode;
  final String? name;
  final String? email;
  final String? emailVerifiedAt;
  final String? mobile;
  final String? profileImage;
  final String? dob;
  final String? gender;
  final String? status;
  final String? type;
  final int? isCodEligible;
  final int? isAdmin;
  final String? referralCode;
  final String? walletAmount;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;

  VendorUser({
    this.id,
    this.customerCode,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.mobile,
    this.profileImage,
    this.dob,
    this.gender,
    this.status,
    this.type,
    this.isCodEligible,
    this.isAdmin,
    this.referralCode,
    this.walletAmount,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory VendorUser.fromJson(Map<String, dynamic> json) => VendorUser(
        id: json['id'] as int,
        customerCode: json['customer_code'] as String,
        name: json['name'] as String?,
        email: json['email'] as String?,
        emailVerifiedAt: json['email_verified_at'] as String?,
        mobile: json['mobile'] as String,
        profileImage: json['profile_image'] as String?,
        dob: json['dob'] as String?,
        gender: json['gender'] as String?,
        status: json['status'] as String?,
        type: json['type'] as String,
        isCodEligible: (json['is_cod_eligible'] as num).toInt(),
        isAdmin: (json['is_admin'] as num).toInt(),
        referralCode: json['referral_code'] as String,
        walletAmount: json['wallet_amount'] as String,
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'customer_code': customerCode,
        'name': name,
        'email': email,
        'email_verified_at': emailVerifiedAt,
        'mobile': mobile,
        'profile_image': profileImage,
        'dob': dob,
        'gender': gender,
        'status': status,
        'type': type,
        'is_cod_eligible': isCodEligible,
        'is_admin': isAdmin,
        'referral_code': referralCode,
        'wallet_amount': walletAmount,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class ServiceModel {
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

  ServiceModel({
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

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      flowCode: json['flow_code'] ?? '',
      icon: json['icon'] ?? '',
      imageAlt: json['image_alt'] ?? '',
      platformFee: json['platform_fee'] ?? '',
      urlSlug: json['url_slug'] ?? '',
      isProduct: json['is_product'] ?? 0,
      showInFirstSix: json['show_in_first_six'] ?? 0,
      isContentSettings: json['is_content_settings'] ?? 0,
      status: json['status'] ?? 0,
      createdBy: json['created_by'] ?? 0,
      updatedBy: json['updated_by'] ?? 0,
      deletedAt: json['deleted_at'],
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      imageUrl: json['image_url'] ?? '',
      formattedCreatedAt: json['formatted_created_at'] ?? '',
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

class LoggedVendorDetails {
  final int? id;
  final String? vendorCode;
  final String? type;
  final int? serviceId;
  final int? categoryId;
  final int? userId;
  final String? vendorType;
  final String? vendorName;
  final String? ownerName;
  final String? regMobileNo;
  final String? altMobileNo;
  final String? email;
  final int? cityId;
  final int? areaId;
  final String? logo;
  final String? appCoverImage;
  final String? webCoverImage;
  final String? address;
  final String? place;
  final String? latitude;
  final String? longitude;
  final int? noRespondCount;
  final int? isAdminApproved;
  final int? avgRating;
  final int? isChauffeurLicense;
  final int? isSuspended;
  final int? status;
  final int? createdBy;
  final int? updatedBy;
  final String? deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? logoUrl;
  final String? formattedCreatedAt;
  final VendorUser? user;
  final KycInfo? kycInfo;
  final ServiceModel? service;
  LoggedVendorDetails({
    this.id,
    this.vendorCode,
    this.type,
    this.serviceId,
    this.categoryId,
    this.userId,
    this.vendorType,
    this.vendorName,
    this.ownerName,
    this.regMobileNo,
    this.altMobileNo,
    this.email,
    this.cityId,
    this.areaId,
    this.logo,
    this.appCoverImage,
    this.webCoverImage,
    this.address,
    this.place,
    this.latitude,
    this.longitude,
    this.noRespondCount,
    this.isAdminApproved,
    this.avgRating,
    this.isChauffeurLicense,
    this.isSuspended,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.logoUrl,
    this.formattedCreatedAt,
    this.user,
    this.kycInfo,
    this.service,
  });

  factory LoggedVendorDetails.fromJson(Map<String, dynamic> json) =>
      LoggedVendorDetails(
        id: json['id'] as int,
        vendorCode: json['vendor_code'] as String,
        type: json['type'] as String,
        serviceId: (json['service_id'] as num?)?.toInt() ?? 0,
        categoryId: (json['category_id'] as num?)?.toInt() ?? 0,
        userId: (json['user_id'] as num?)?.toInt() ?? 0,
        vendorType: json['vendor_type'] as String,
        vendorName: json['vendor_name'] as String,
        ownerName: json['owner_name'] as String,
        regMobileNo: json['reg_mobile_no'] as String,
        altMobileNo: json['alt_mobile_no'] as String?,
        email: json['email'] as String?,
        cityId: (json['city_id'] as num?)?.toInt() ?? 0,
        areaId: (json['area_id'] as num?)?.toInt() ?? 0,
        logo: json['logo'] as String?,
        appCoverImage: json['app_cover_image'] as String?,
        webCoverImage: json['web_cover_image'] as String?,
        address: json['address'] as String?,
        place: json['place'] as String?,
        latitude: json['latitude'] as String?,
        longitude: json['longitude'] as String?,
        noRespondCount: (json['no_respond_count'] as num?)?.toInt() ?? 0,
        isAdminApproved: (json['is_admin_approved'] as num?)?.toInt() ?? 0,
        avgRating: (json['avg_rating'] as num?)?.toInt() ?? 0,
        isChauffeurLicense:
            (json['is_chauffeur_license'] as num?)?.toInt() ?? 0,
        isSuspended: (json['is_suspended'] as num?)?.toInt() ?? 0,
        status: (json['status'] as num?)?.toInt() ?? 0,
        createdBy: (json['created_by'] as num?)?.toInt() ?? 0,
        updatedBy: (json['updated_by'] as num?)?.toInt() ?? 0,
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        logoUrl: json['logo_url'] as String?,
        formattedCreatedAt: json['formatted_created_at'] as String,
        user: VendorUser.fromJson(json['user'] as Map<String, dynamic>),
        kycInfo: json['kyc_info'] != null
            ? KycInfo.fromJson(json['kyc_info'] as Map<String, dynamic>)
            : KycInfo(), // <-- empty object (make sure you have a default constructor)
        service: json['service'] != null
            ? ServiceModel.fromJson(json['service'] as Map<String, dynamic>)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'vendor_code': vendorCode,
        'type': type,
        'service_id': serviceId,
        'category_id': categoryId,
        'user_id': userId,
        'vendor_type': vendorType,
        'vendor_name': vendorName,
        'owner_name': ownerName,
        'reg_mobile_no': regMobileNo,
        'alt_mobile_no': altMobileNo,
        'email': email,
        'city_id': cityId,
        'area_id': areaId,
        'logo': logo,
        'app_cover_image': appCoverImage,
        'web_cover_image': webCoverImage,
        'address': address,
        'place': place,
        'latitude': latitude,
        'longitude': longitude,
        'no_respond_count': noRespondCount,
        'is_admin_approved': isAdminApproved,
        'avg_rating': avgRating,
        'is_chauffeur_license': isChauffeurLicense,
        'is_suspended': isSuspended,
        'status': status,
        'created_by': createdBy,
        'updated_by': updatedBy,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'logo_url': logoUrl,
        'formatted_created_at': formattedCreatedAt,
        'user': user?.toJson(),
        'kyc_info': kycInfo?.toJson(),
        'service': service?.toJson(),
      };
}

class LoggedVendorDetailsResponse {
  final int? errorcode;
  final String? errormessage;
  final LoggedVendorDetails? data;

  LoggedVendorDetailsResponse({
    this.errorcode,
    this.errormessage,
    this.data,
  });

  factory LoggedVendorDetailsResponse.fromJson(Map<String, dynamic> json) =>
      LoggedVendorDetailsResponse(
        errorcode: (json['errorcode'] as num).toInt(),
        errormessage: json['errormessage'] as String,
        data:
            LoggedVendorDetails.fromJson(json['data'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'errorcode': errorcode,
        'errormessage': errormessage,
        'data': data?.toJson(),
      };
}
