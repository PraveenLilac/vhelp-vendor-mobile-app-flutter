class AppNotification {
  final int id;
  final String title;
  final String? image;
  final String message;
  final String appName;
  final String? vendorType;
  final int? vendorId;
  final int? categoryId;
  final String status;
  final int createdBy;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final String? imageUrl;
  final String formattedCreatedAt;

  AppNotification({
    required this.id,
    required this.title,
    this.image,
    required this.message,
    required this.appName,
    this.vendorType,
    this.vendorId,
    this.categoryId,
    required this.status,
    required this.createdBy,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    this.imageUrl,
    required this.formattedCreatedAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      AppNotification(
        id: json['id'] as int,
        title: json['title'] as String,
        image: json['image'] as String?,
        message: json['message'] as String,
        appName: json['app_name'] as String,
        vendorType: json['vendor_type'] as String?,
        vendorId: json['vendor_id'] as int?,
        categoryId: json['category_id'] as int?,
        status: json['status'] as String,
        createdBy: (json['created_by'] as num).toInt(),
        deletedAt: json['deleted_at'] as String?,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        imageUrl: json['image_url'] as String?,
        formattedCreatedAt: json['formatted_created_at'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'image': image,
        'message': message,
        'app_name': appName,
        'vendor_type': vendorType,
        'vendor_id': vendorId,
        'category_id': categoryId,
        'status': status,
        'created_by': createdBy,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'image_url': imageUrl,
        'formatted_created_at': formattedCreatedAt,
      };
}

class NotificationsResponse {
  final int errorcode;
  final String errormessage;
  final Map<String, List<AppNotification>> data;

  NotificationsResponse({
    required this.errorcode,
    required this.errormessage,
    required this.data,
  });

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'] as Map<String, dynamic>? ?? {};
    final mapped = <String, List<AppNotification>>{};
    rawData.forEach((key, value) {
      final list = (value as List<dynamic>)
          .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
          .toList();
      mapped[key] = list;
    });
    return NotificationsResponse(
      errorcode: (json['errorcode'] as num).toInt(),
      errormessage: json['errormessage'] as String,
      data: mapped,
    );
  }

  Map<String, dynamic> toJson() => {
        'errorcode': errorcode,
        'errormessage': errormessage,
        'data':
            data.map((k, v) => MapEntry(k, v.map((e) => e.toJson()).toList())),
      };
}
