// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryResponseModelImpl _$$CategoryResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CategoryResponseModelImpl(
      errorcode: (json['errorcode'] as num).toInt(),
      errormessage: json['errormessage'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CategoryResponseModelImplToJson(
        _$CategoryResponseModelImpl instance) =>
    <String, dynamic>{
      'errorcode': instance.errorcode,
      'errormessage': instance.errormessage,
      'data': instance.data,
    };

_$CategoryModelImpl _$$CategoryModelImplFromJson(Map<String, dynamic> json) =>
    _$CategoryModelImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      serviceId: (json['service_id'] as num).toInt(),
      type: json['type'] as String?,
      urlSlug: json['url_slug'] as String,
      vendorId: (json['vendor_id'] as num?)?.toInt(),
      isParent: (json['is_parent'] as num).toInt(),
      parentId: (json['parent_id'] as num?)?.toInt(),
      appIcon: json['app_icon'] as String?,
      webIcon: json['web_icon'] as String?,
      imageAlt: json['image_alt'] as String?,
      showInFirstSix: (json['show_in_first_six'] as num).toInt(),
      isAdminApproved: (json['is_admin_approved'] as num).toInt(),
      isSystemDefault: (json['is_system_default'] as num).toInt(),
      minCartValue: (json['min_cart_value'] as num).toInt(),
      status: (json['status'] as num).toInt(),
      createdBy: (json['created_by'] as num).toInt(),
      updatedBy: (json['updated_by'] as num).toInt(),
      deletedAt: json['deleted_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      appIconUrl: json['app_icon_url'] as String?,
      webIconUrl: json['web_icon_url'] as String?,
      formattedCreatedAt: json['formatted_created_at'] as String,
      bannerImage: json['banner_image'] as String?,
      iconImage: json['icon_image'] as String?,
    );

Map<String, dynamic> _$$CategoryModelImplToJson(_$CategoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'service_id': instance.serviceId,
      'type': instance.type,
      'url_slug': instance.urlSlug,
      'vendor_id': instance.vendorId,
      'is_parent': instance.isParent,
      'parent_id': instance.parentId,
      'app_icon': instance.appIcon,
      'web_icon': instance.webIcon,
      'image_alt': instance.imageAlt,
      'show_in_first_six': instance.showInFirstSix,
      'is_admin_approved': instance.isAdminApproved,
      'is_system_default': instance.isSystemDefault,
      'min_cart_value': instance.minCartValue,
      'status': instance.status,
      'created_by': instance.createdBy,
      'updated_by': instance.updatedBy,
      'deleted_at': instance.deletedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'app_icon_url': instance.appIconUrl,
      'web_icon_url': instance.webIconUrl,
      'formatted_created_at': instance.formattedCreatedAt,
      'banner_image': instance.bannerImage,
      'icon_image': instance.iconImage,
    };
