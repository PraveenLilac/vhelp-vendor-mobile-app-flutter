// Model class for DeliveryPartner
class DeliveryPartner {
  final String? id;
  final String? name;
  final String? status;
  final String? avatar;

  DeliveryPartner({
    this.id,
    this.name,
    this.status,
    this.avatar,
  });
}

class DeliveryPartnerModel {
  DeliveryPartnerModel({
    this.id,
    this.serviceId,
    this.deliveryPartnerType,
    this.userId,
    this.deliveryPartnerCode,
    this.vendorId,
    this.name,
    this.mobile,
    this.email,
    this.dob,
    this.gender,
    this.cityId,
    this.areaId,
    this.latitude,
    this.longitude,
    this.remarks,
    this.image,
    this.inHandFloatingCash,
    this.availableStatus,
    this.isAdminApproved,
    this.status,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
    this.deliveryPartnerDetails,
  });

  final int? id;
  final int? serviceId;
  final String? deliveryPartnerType;
  final int? userId;
  final String? deliveryPartnerCode;
  final int? vendorId;
  final String? name;
  final String? mobile;
  final String? email;
  final dynamic dob;
  final String? gender;
  final int? cityId;
  final dynamic areaId;
  final dynamic latitude;
  final dynamic longitude;
  final String? remarks;
  final String? image;
  final String? inHandFloatingCash;
  final String? availableStatus;
  final int? isAdminApproved;
  final String? status;
  final int? createdBy;
  final int? updatedBy;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final dynamic deliveryPartnerDetails;

  factory DeliveryPartnerModel.fromJson(Map<String, dynamic> json) {
    return DeliveryPartnerModel(
      id: json["id"],
      serviceId: json["service_id"],
      deliveryPartnerType: json["delivery_partner_type"],
      userId: json["user_id"],
      deliveryPartnerCode: json["delivery_partner_code"],
      vendorId: json["vendor_id"],
      name: json["name"],
      mobile: json["mobile"],
      email: json["email"],
      dob: json["dob"],
      gender: json["gender"],
      cityId: json["city_id"],
      areaId: json["area_id"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      remarks: json["remarks"],
      image: json["image"],
      inHandFloatingCash: json["in_hand_floating_cash"],
      availableStatus: json["available_status"],
      isAdminApproved: json["is_admin_approved"],
      status: json["status"],
      createdBy: json["created_by"],
      updatedBy: json["updated_by"],
      deletedAt: json["deleted_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      deliveryPartnerDetails: json["delivery_partner_details"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "service_id": serviceId,
        "delivery_partner_type": deliveryPartnerType,
        "user_id": userId,
        "delivery_partner_code": deliveryPartnerCode,
        "vendor_id": vendorId,
        "name": name,
        "mobile": mobile,
        "email": email,
        "dob": dob,
        "gender": gender,
        "city_id": cityId,
        "area_id": areaId,
        "latitude": latitude,
        "longitude": longitude,
        "remarks": remarks,
        "image": image,
        "in_hand_floating_cash": inHandFloatingCash,
        "available_status": availableStatus,
        "is_admin_approved": isAdminApproved,
        "status": status,
        "created_by": createdBy,
        "updated_by": updatedBy,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "image_url": imageUrl,
        "delivery_partner_details": deliveryPartnerDetails,
      };
}
