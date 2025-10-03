class VendorReviewUser {
  final int id;
  final String customerCode;
  final String name;
  final String email;
  final String? emailVerifiedAt;
  final String mobile;
  final String? profileImage;
  final String? dob;
  final String? gender;
  final String? status;
  final int registrationStatus;
  final String type;
  final int isCodEligible;
  final int isAdmin;
  final String referralCode;
  final String walletAmount;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final String? profileImageUrl;

  VendorReviewUser({
    required this.id,
    required this.customerCode,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    required this.mobile,
    this.profileImage,
    this.dob,
    this.gender,
    this.status,
    required this.registrationStatus,
    required this.type,
    required this.isCodEligible,
    required this.isAdmin,
    required this.referralCode,
    required this.walletAmount,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    this.profileImageUrl,
  });

  factory VendorReviewUser.fromJson(Map<String, dynamic> json) =>
      VendorReviewUser(
        id: json['id'] as int,
        customerCode: json['customer_code'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        emailVerifiedAt: json['email_verified_at'] as String?,
        mobile: json['mobile'] as String,
        profileImage: json['profile_image'] as String?,
        dob: json['dob'] as String?,
        gender: json['gender'] as String?,
        status: json['status'] as String?,
        registrationStatus: (json['registration_status'] as num).toInt(),
        type: json['type'] as String,
        isCodEligible: (json['is_cod_eligible'] as num).toInt(),
        isAdmin: (json['is_admin'] as num).toInt(),
        referralCode: json['referral_code'] as String,
        walletAmount: json['wallet_amount'] as String,
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        profileImageUrl: json['profile_image_url'] as String?,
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
        'registration_status': registrationStatus,
        'type': type,
        'is_cod_eligible': isCodEligible,
        'is_admin': isAdmin,
        'referral_code': referralCode,
        'wallet_amount': walletAmount,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'profile_image_url': profileImageUrl,
      };
}

class VendorReview {
  final int id;
  final int serviceId;
  final int userId;
  final String? productType;
  final String? productId;
  final String orderType;
  final int orderId;
  final int categoryId;
  final int vendorId;
  final String? deliveryPartnerId;
  final String rating;
  final String review;
  final int status;
  final String? createdBy;
  final String? updatedBy;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final String formattedTime;
  final VendorReviewUser user;

  VendorReview({
    required this.id,
    required this.serviceId,
    required this.userId,
    this.productType,
    this.productId,
    required this.orderType,
    required this.orderId,
    required this.categoryId,
    required this.vendorId,
    this.deliveryPartnerId,
    required this.rating,
    required this.review,
    required this.status,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.formattedTime,
    required this.user,
  });

  factory VendorReview.fromJson(Map<String, dynamic> json) => VendorReview(
        id: json['id'] as int,
        serviceId: (json['service_id'] as num).toInt(),
        userId: (json['user_id'] as num).toInt(),
        productType: json['product_type'] as String?,
        productId: json['product_id'] as String?,
        orderType: json['order_type'] as String,
        orderId: (json['order_id'] as num).toInt(),
        categoryId: (json['category_id'] as num).toInt(),
        vendorId: (json['vendor_id'] as num).toInt(),
        deliveryPartnerId: json['delivery_partner_id'] as String?,
        rating: json['rating'] as String,
        review: json['review'] as String,
        status: (json['status'] as num).toInt(),
        createdBy: json['created_by'] as String?,
        updatedBy: json['updated_by'] as String?,
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        formattedTime: json['formatted_time'] as String,
        user: VendorReviewUser.fromJson(json['user'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'service_id': serviceId,
        'user_id': userId,
        'product_type': productType,
        'product_id': productId,
        'order_type': orderType,
        'order_id': orderId,
        'category_id': categoryId,
        'vendor_id': vendorId,
        'delivery_partner_id': deliveryPartnerId,
        'rating': rating,
        'review': review,
        'status': status,
        'created_by': createdBy,
        'updated_by': updatedBy,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'formatted_time': formattedTime,
        'user': user.toJson(),
      };
}

class VendorReviewsResponse {
  final int errorcode;
  final String errormessage;
  final List<VendorReview> data;

  VendorReviewsResponse({
    required this.errorcode,
    required this.errormessage,
    required this.data,
  });

  factory VendorReviewsResponse.fromJson(Map<String, dynamic> json) =>
      VendorReviewsResponse(
        errorcode: (json['errorcode'] as num).toInt(),
        errormessage: json['errormessage'] as String,
        data: (json['data'] as List<dynamic>)
            .map((e) => VendorReview.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'errorcode': errorcode,
        'errormessage': errormessage,
        'data': data.map((e) => e.toJson()).toList(),
      };
}
