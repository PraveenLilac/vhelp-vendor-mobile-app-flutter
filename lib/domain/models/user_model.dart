class UserModel {
  final int id;
  final String customerCode;
  final String? name;
  final String email;
  final String? emailVerifiedAt;
  final String mobile;
  final String? profileImage;
  final String? dob;
  final String? gender;
  final String? status;
  final String? type;
  final int isCodEligible;
  final int isAdmin;
  final String referralCode;
  final String walletAmount;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final String token;

  UserModel({
    required this.id,
    required this.customerCode,
    this.name,
    required this.email,
    this.emailVerifiedAt,
    required this.mobile,
    this.profileImage,
    this.dob,
    this.gender,
    this.status,
    this.type,
    required this.isCodEligible,
    required this.isAdmin,
    required this.referralCode,
    required this.walletAmount,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as int,
        customerCode: json['customer_code'] as String,
        name: json['name'] as String?,
        email: json['email'] as String,
        emailVerifiedAt: json['email_verified_at'] as String?,
        mobile: json['mobile'] as String,
        profileImage: json['profile_image'] as String?,
        dob: json['dob'] as String?,
        gender: json['gender'] as String?,
        status: json['status'] as String?,
        type: json['type'] as String?,
        isCodEligible: (json['is_cod_eligible'] as num).toInt(),
        isAdmin: (json['is_admin'] as num).toInt(),
        referralCode: json['referral_code'] as String,
        walletAmount: json['wallet_amount'] as String,
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        token: json['token'] as String,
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
        'token': token,
      };
}

class LoginResponseModel {
  final int errorcode;
  final String errormessage;
  final UserModel data;

  LoginResponseModel({
    required this.errorcode,
    required this.errormessage,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        errorcode: (json['errorcode'] as num).toInt(),
        errormessage: json['errormessage'] as String,
        data: UserModel.fromJson(json['data'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        'errorcode': errorcode,
        'errormessage': errormessage,
        'data': data.toJson(),
      };
}
