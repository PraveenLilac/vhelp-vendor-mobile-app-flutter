import 'dart:io';

class VendorRegistrationRequestModel {
  final String vendorName;
  final int serviceId;
  final int? categoryId;
  final String ownerName;
  final String regMobileNo;
  final String email;
  final String? altNo;
  final int cityId;
  final int areaId;
  final double latitude;
  final double longitude;
  final File? logo;

  VendorRegistrationRequestModel({
    required this.vendorName,
    required this.serviceId,
    this.categoryId,
    required this.ownerName,
    required this.regMobileNo,
    required this.email,
    this.altNo,
    required this.cityId,
    required this.areaId,
    required this.latitude,
    required this.longitude,
    this.logo,
  });

  Map<String, dynamic> toJson() {
    return {
      'vendor_name': vendorName,
      'service_id': serviceId,
      if (categoryId != null) 'category_id': categoryId,
      'owner_name': ownerName,
      'reg_mobile_no': regMobileNo,
      'email': email,
      if (altNo != null) 'alt_no': altNo,
      'city_id': cityId,
      'area_id': areaId,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  // For FormData when uploading with image
  Map<String, String> toFormFields() {
    final fields = <String, String>{
      'vendor_name': vendorName,
      'service_id': serviceId.toString(),
      'owner_name': ownerName,
      'reg_mobile_no': regMobileNo,
      'email': email,
      'city_id': cityId.toString(),
      'area_id': areaId.toString(),
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
    };

    if (categoryId != null) {
      fields['category_id'] = categoryId.toString();
    }

    if (altNo != null) {
      fields['alt_no'] = altNo!;
    }

    return fields;
  }
}
