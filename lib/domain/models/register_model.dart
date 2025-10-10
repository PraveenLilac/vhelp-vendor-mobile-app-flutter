class VendorServiceProviderModel {
  VendorServiceProviderModel({
     this.id,
     this.type,
     this.vendorType,
     this.vendorName,
     this.serviceId,
     this.categoryId,
     this.ownerName,
     this.regMobileNo,
     this.email,
     this.altMobileNo,
     this.cityId,
     this.areaId,
     this.latitude,
     this.longitude,
     this.createdBy,
     this.vendorCode,
     this.updatedAt,
     this.createdAt,
     this.logoUrl,
     this.formattedCreatedAt,
  });

  final int? id;
  final String? type;
  final String? vendorType;
  final String? vendorName;
  final int? serviceId;
  final int? categoryId;
  final String? ownerName;
  final String? regMobileNo;
  final String? email;
  final String? altMobileNo;
  final int? cityId;
  final int? areaId;
  final double? latitude;
  final double? longitude;
  final dynamic createdBy;
  final String? vendorCode;
  final DateTime? updatedAt;
  final DateTime? createdAt;
  final dynamic logoUrl;
  final String? formattedCreatedAt;

  factory VendorServiceProviderModel.fromJson(Map<String, dynamic> json) {
    return VendorServiceProviderModel(
      id: json["id"],
      type: json["type"],
      vendorType: json["vendor_type"],
      vendorName: json["vendor_name"],
      serviceId: json["service_id"],
      categoryId: json["category_id"],
      ownerName: json["owner_name"],
      regMobileNo: json["reg_mobile_no"],
      email: json["email"],
      altMobileNo: json["alt_mobile_no"],
      cityId: json["city_id"],
      areaId: json["area_id"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      createdBy: json["created_by"],
      vendorCode: json["vendor_code"],
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      logoUrl: json["logo_url"],
      formattedCreatedAt: json["formatted_created_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "vendor_type": vendorType,
        "vendor_name": vendorName,
        "service_id": serviceId,
        "category_id": categoryId,
        "owner_name": ownerName,
        "reg_mobile_no": regMobileNo,
        "email": email,
        "alt_mobile_no": altMobileNo,
        "city_id": cityId,
        "area_id": areaId,
        "latitude": latitude,
        "longitude": longitude,
        "created_by": createdBy,
        "vendor_code": vendorCode,
        "updated_at": updatedAt?.toIso8601String(),
        "created_at": createdAt?.toIso8601String(),
        "logo_url": logoUrl,
        "formatted_created_at": formattedCreatedAt,
      };
}
