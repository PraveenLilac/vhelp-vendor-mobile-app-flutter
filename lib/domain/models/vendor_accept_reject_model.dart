class VendorAcceptOrderResponseModel {
  final int errorcode;
  final String errormessage;

  VendorAcceptOrderResponseModel({
    required this.errorcode,
    required this.errormessage,
  });

  factory VendorAcceptOrderResponseModel.fromJson(Map<String, dynamic> json) {
    return VendorAcceptOrderResponseModel(
      errorcode: json['errorcode'] ?? 1,
      errormessage: json['errormessage'] ?? 'Unknown error',
    );
  }

  Map<String, dynamic> toJson() => {
        'errorcode': errorcode,
        'errormessage': errormessage,
      };

  bool get isSuccess => errorcode == 0;
}
