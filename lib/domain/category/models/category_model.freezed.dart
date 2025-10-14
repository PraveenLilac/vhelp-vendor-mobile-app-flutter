// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CategoryResponseModel _$CategoryResponseModelFromJson(
    Map<String, dynamic> json) {
  return _CategoryResponseModel.fromJson(json);
}

/// @nodoc
mixin _$CategoryResponseModel {
  int get errorcode => throw _privateConstructorUsedError;
  String get errormessage => throw _privateConstructorUsedError;
  List<CategoryModel> get data => throw _privateConstructorUsedError;

  /// Serializes this CategoryResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryResponseModelCopyWith<CategoryResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryResponseModelCopyWith<$Res> {
  factory $CategoryResponseModelCopyWith(CategoryResponseModel value,
          $Res Function(CategoryResponseModel) then) =
      _$CategoryResponseModelCopyWithImpl<$Res, CategoryResponseModel>;
  @useResult
  $Res call({int errorcode, String errormessage, List<CategoryModel> data});
}

/// @nodoc
class _$CategoryResponseModelCopyWithImpl<$Res,
        $Val extends CategoryResponseModel>
    implements $CategoryResponseModelCopyWith<$Res> {
  _$CategoryResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? errorcode = null,
    Object? errormessage = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      errorcode: null == errorcode
          ? _value.errorcode
          : errorcode // ignore: cast_nullable_to_non_nullable
              as int,
      errormessage: null == errormessage
          ? _value.errormessage
          : errormessage // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryResponseModelImplCopyWith<$Res>
    implements $CategoryResponseModelCopyWith<$Res> {
  factory _$$CategoryResponseModelImplCopyWith(
          _$CategoryResponseModelImpl value,
          $Res Function(_$CategoryResponseModelImpl) then) =
      __$$CategoryResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int errorcode, String errormessage, List<CategoryModel> data});
}

/// @nodoc
class __$$CategoryResponseModelImplCopyWithImpl<$Res>
    extends _$CategoryResponseModelCopyWithImpl<$Res,
        _$CategoryResponseModelImpl>
    implements _$$CategoryResponseModelImplCopyWith<$Res> {
  __$$CategoryResponseModelImplCopyWithImpl(_$CategoryResponseModelImpl _value,
      $Res Function(_$CategoryResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? errorcode = null,
    Object? errormessage = null,
    Object? data = null,
  }) {
    return _then(_$CategoryResponseModelImpl(
      errorcode: null == errorcode
          ? _value.errorcode
          : errorcode // ignore: cast_nullable_to_non_nullable
              as int,
      errormessage: null == errormessage
          ? _value.errormessage
          : errormessage // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryResponseModelImpl implements _CategoryResponseModel {
  const _$CategoryResponseModelImpl(
      {required this.errorcode,
      required this.errormessage,
      required final List<CategoryModel> data})
      : _data = data;

  factory _$CategoryResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryResponseModelImplFromJson(json);

  @override
  final int errorcode;
  @override
  final String errormessage;
  final List<CategoryModel> _data;
  @override
  List<CategoryModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CategoryResponseModel(errorcode: $errorcode, errormessage: $errormessage, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryResponseModelImpl &&
            (identical(other.errorcode, errorcode) ||
                other.errorcode == errorcode) &&
            (identical(other.errormessage, errormessage) ||
                other.errormessage == errormessage) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, errorcode, errormessage,
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of CategoryResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryResponseModelImplCopyWith<_$CategoryResponseModelImpl>
      get copyWith => __$$CategoryResponseModelImplCopyWithImpl<
          _$CategoryResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryResponseModelImplToJson(
      this,
    );
  }
}

abstract class _CategoryResponseModel implements CategoryResponseModel {
  const factory _CategoryResponseModel(
      {required final int errorcode,
      required final String errormessage,
      required final List<CategoryModel> data}) = _$CategoryResponseModelImpl;

  factory _CategoryResponseModel.fromJson(Map<String, dynamic> json) =
      _$CategoryResponseModelImpl.fromJson;

  @override
  int get errorcode;
  @override
  String get errormessage;
  @override
  List<CategoryModel> get data;

  /// Create a copy of CategoryResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryResponseModelImplCopyWith<_$CategoryResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) {
  return _CategoryModel.fromJson(json);
}

/// @nodoc
mixin _$CategoryModel {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_id')
  int get serviceId => throw _privateConstructorUsedError;
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'url_slug')
  String get urlSlug => throw _privateConstructorUsedError;
  @JsonKey(name: 'vendor_id')
  int? get vendorId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_parent')
  int get isParent => throw _privateConstructorUsedError;
  @JsonKey(name: 'parent_id')
  int? get parentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'app_icon')
  String? get appIcon => throw _privateConstructorUsedError;
  @JsonKey(name: 'web_icon')
  String? get webIcon => throw _privateConstructorUsedError;
  @JsonKey(name: 'image_alt')
  String? get imageAlt => throw _privateConstructorUsedError;
  @JsonKey(name: 'show_in_first_six')
  int get showInFirstSix => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_admin_approved')
  int get isAdminApproved => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_system_default')
  int get isSystemDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'min_cart_value')
  int get minCartValue => throw _privateConstructorUsedError;
  int get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_by')
  int get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_by')
  int get updatedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'deleted_at')
  String? get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'app_icon_url')
  String? get appIconUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'web_icon_url')
  String? get webIconUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'formatted_created_at')
  String get formattedCreatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'banner_image')
  String? get bannerImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'icon_image')
  String? get iconImage => throw _privateConstructorUsedError;

  /// Serializes this CategoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryModelCopyWith<CategoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryModelCopyWith<$Res> {
  factory $CategoryModelCopyWith(
          CategoryModel value, $Res Function(CategoryModel) then) =
      _$CategoryModelCopyWithImpl<$Res, CategoryModel>;
  @useResult
  $Res call(
      {int id,
      String title,
      @JsonKey(name: 'service_id') int serviceId,
      String? type,
      @JsonKey(name: 'url_slug') String urlSlug,
      @JsonKey(name: 'vendor_id') int? vendorId,
      @JsonKey(name: 'is_parent') int isParent,
      @JsonKey(name: 'parent_id') int? parentId,
      @JsonKey(name: 'app_icon') String? appIcon,
      @JsonKey(name: 'web_icon') String? webIcon,
      @JsonKey(name: 'image_alt') String? imageAlt,
      @JsonKey(name: 'show_in_first_six') int showInFirstSix,
      @JsonKey(name: 'is_admin_approved') int isAdminApproved,
      @JsonKey(name: 'is_system_default') int isSystemDefault,
      @JsonKey(name: 'min_cart_value') int minCartValue,
      int status,
      @JsonKey(name: 'created_by') int createdBy,
      @JsonKey(name: 'updated_by') int updatedBy,
      @JsonKey(name: 'deleted_at') String? deletedAt,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt,
      @JsonKey(name: 'app_icon_url') String? appIconUrl,
      @JsonKey(name: 'web_icon_url') String? webIconUrl,
      @JsonKey(name: 'formatted_created_at') String formattedCreatedAt,
      @JsonKey(name: 'banner_image') String? bannerImage,
      @JsonKey(name: 'icon_image') String? iconImage});
}

/// @nodoc
class _$CategoryModelCopyWithImpl<$Res, $Val extends CategoryModel>
    implements $CategoryModelCopyWith<$Res> {
  _$CategoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? serviceId = null,
    Object? type = freezed,
    Object? urlSlug = null,
    Object? vendorId = freezed,
    Object? isParent = null,
    Object? parentId = freezed,
    Object? appIcon = freezed,
    Object? webIcon = freezed,
    Object? imageAlt = freezed,
    Object? showInFirstSix = null,
    Object? isAdminApproved = null,
    Object? isSystemDefault = null,
    Object? minCartValue = null,
    Object? status = null,
    Object? createdBy = null,
    Object? updatedBy = null,
    Object? deletedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? appIconUrl = freezed,
    Object? webIconUrl = freezed,
    Object? formattedCreatedAt = null,
    Object? bannerImage = freezed,
    Object? iconImage = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      urlSlug: null == urlSlug
          ? _value.urlSlug
          : urlSlug // ignore: cast_nullable_to_non_nullable
              as String,
      vendorId: freezed == vendorId
          ? _value.vendorId
          : vendorId // ignore: cast_nullable_to_non_nullable
              as int?,
      isParent: null == isParent
          ? _value.isParent
          : isParent // ignore: cast_nullable_to_non_nullable
              as int,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      appIcon: freezed == appIcon
          ? _value.appIcon
          : appIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      webIcon: freezed == webIcon
          ? _value.webIcon
          : webIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      imageAlt: freezed == imageAlt
          ? _value.imageAlt
          : imageAlt // ignore: cast_nullable_to_non_nullable
              as String?,
      showInFirstSix: null == showInFirstSix
          ? _value.showInFirstSix
          : showInFirstSix // ignore: cast_nullable_to_non_nullable
              as int,
      isAdminApproved: null == isAdminApproved
          ? _value.isAdminApproved
          : isAdminApproved // ignore: cast_nullable_to_non_nullable
              as int,
      isSystemDefault: null == isSystemDefault
          ? _value.isSystemDefault
          : isSystemDefault // ignore: cast_nullable_to_non_nullable
              as int,
      minCartValue: null == minCartValue
          ? _value.minCartValue
          : minCartValue // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int,
      updatedBy: null == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      appIconUrl: freezed == appIconUrl
          ? _value.appIconUrl
          : appIconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      webIconUrl: freezed == webIconUrl
          ? _value.webIconUrl
          : webIconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      formattedCreatedAt: null == formattedCreatedAt
          ? _value.formattedCreatedAt
          : formattedCreatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      bannerImage: freezed == bannerImage
          ? _value.bannerImage
          : bannerImage // ignore: cast_nullable_to_non_nullable
              as String?,
      iconImage: freezed == iconImage
          ? _value.iconImage
          : iconImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryModelImplCopyWith<$Res>
    implements $CategoryModelCopyWith<$Res> {
  factory _$$CategoryModelImplCopyWith(
          _$CategoryModelImpl value, $Res Function(_$CategoryModelImpl) then) =
      __$$CategoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String title,
      @JsonKey(name: 'service_id') int serviceId,
      String? type,
      @JsonKey(name: 'url_slug') String urlSlug,
      @JsonKey(name: 'vendor_id') int? vendorId,
      @JsonKey(name: 'is_parent') int isParent,
      @JsonKey(name: 'parent_id') int? parentId,
      @JsonKey(name: 'app_icon') String? appIcon,
      @JsonKey(name: 'web_icon') String? webIcon,
      @JsonKey(name: 'image_alt') String? imageAlt,
      @JsonKey(name: 'show_in_first_six') int showInFirstSix,
      @JsonKey(name: 'is_admin_approved') int isAdminApproved,
      @JsonKey(name: 'is_system_default') int isSystemDefault,
      @JsonKey(name: 'min_cart_value') int minCartValue,
      int status,
      @JsonKey(name: 'created_by') int createdBy,
      @JsonKey(name: 'updated_by') int updatedBy,
      @JsonKey(name: 'deleted_at') String? deletedAt,
      @JsonKey(name: 'created_at') String createdAt,
      @JsonKey(name: 'updated_at') String updatedAt,
      @JsonKey(name: 'app_icon_url') String? appIconUrl,
      @JsonKey(name: 'web_icon_url') String? webIconUrl,
      @JsonKey(name: 'formatted_created_at') String formattedCreatedAt,
      @JsonKey(name: 'banner_image') String? bannerImage,
      @JsonKey(name: 'icon_image') String? iconImage});
}

/// @nodoc
class __$$CategoryModelImplCopyWithImpl<$Res>
    extends _$CategoryModelCopyWithImpl<$Res, _$CategoryModelImpl>
    implements _$$CategoryModelImplCopyWith<$Res> {
  __$$CategoryModelImplCopyWithImpl(
      _$CategoryModelImpl _value, $Res Function(_$CategoryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? serviceId = null,
    Object? type = freezed,
    Object? urlSlug = null,
    Object? vendorId = freezed,
    Object? isParent = null,
    Object? parentId = freezed,
    Object? appIcon = freezed,
    Object? webIcon = freezed,
    Object? imageAlt = freezed,
    Object? showInFirstSix = null,
    Object? isAdminApproved = null,
    Object? isSystemDefault = null,
    Object? minCartValue = null,
    Object? status = null,
    Object? createdBy = null,
    Object? updatedBy = null,
    Object? deletedAt = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? appIconUrl = freezed,
    Object? webIconUrl = freezed,
    Object? formattedCreatedAt = null,
    Object? bannerImage = freezed,
    Object? iconImage = freezed,
  }) {
    return _then(_$CategoryModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      urlSlug: null == urlSlug
          ? _value.urlSlug
          : urlSlug // ignore: cast_nullable_to_non_nullable
              as String,
      vendorId: freezed == vendorId
          ? _value.vendorId
          : vendorId // ignore: cast_nullable_to_non_nullable
              as int?,
      isParent: null == isParent
          ? _value.isParent
          : isParent // ignore: cast_nullable_to_non_nullable
              as int,
      parentId: freezed == parentId
          ? _value.parentId
          : parentId // ignore: cast_nullable_to_non_nullable
              as int?,
      appIcon: freezed == appIcon
          ? _value.appIcon
          : appIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      webIcon: freezed == webIcon
          ? _value.webIcon
          : webIcon // ignore: cast_nullable_to_non_nullable
              as String?,
      imageAlt: freezed == imageAlt
          ? _value.imageAlt
          : imageAlt // ignore: cast_nullable_to_non_nullable
              as String?,
      showInFirstSix: null == showInFirstSix
          ? _value.showInFirstSix
          : showInFirstSix // ignore: cast_nullable_to_non_nullable
              as int,
      isAdminApproved: null == isAdminApproved
          ? _value.isAdminApproved
          : isAdminApproved // ignore: cast_nullable_to_non_nullable
              as int,
      isSystemDefault: null == isSystemDefault
          ? _value.isSystemDefault
          : isSystemDefault // ignore: cast_nullable_to_non_nullable
              as int,
      minCartValue: null == minCartValue
          ? _value.minCartValue
          : minCartValue // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int,
      updatedBy: null == updatedBy
          ? _value.updatedBy
          : updatedBy // ignore: cast_nullable_to_non_nullable
              as int,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      appIconUrl: freezed == appIconUrl
          ? _value.appIconUrl
          : appIconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      webIconUrl: freezed == webIconUrl
          ? _value.webIconUrl
          : webIconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      formattedCreatedAt: null == formattedCreatedAt
          ? _value.formattedCreatedAt
          : formattedCreatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      bannerImage: freezed == bannerImage
          ? _value.bannerImage
          : bannerImage // ignore: cast_nullable_to_non_nullable
              as String?,
      iconImage: freezed == iconImage
          ? _value.iconImage
          : iconImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryModelImpl implements _CategoryModel {
  const _$CategoryModelImpl(
      {required this.id,
      required this.title,
      @JsonKey(name: 'service_id') required this.serviceId,
      this.type,
      @JsonKey(name: 'url_slug') required this.urlSlug,
      @JsonKey(name: 'vendor_id') this.vendorId,
      @JsonKey(name: 'is_parent') required this.isParent,
      @JsonKey(name: 'parent_id') this.parentId,
      @JsonKey(name: 'app_icon') this.appIcon,
      @JsonKey(name: 'web_icon') this.webIcon,
      @JsonKey(name: 'image_alt') this.imageAlt,
      @JsonKey(name: 'show_in_first_six') required this.showInFirstSix,
      @JsonKey(name: 'is_admin_approved') required this.isAdminApproved,
      @JsonKey(name: 'is_system_default') required this.isSystemDefault,
      @JsonKey(name: 'min_cart_value') required this.minCartValue,
      required this.status,
      @JsonKey(name: 'created_by') required this.createdBy,
      @JsonKey(name: 'updated_by') required this.updatedBy,
      @JsonKey(name: 'deleted_at') this.deletedAt,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'app_icon_url') this.appIconUrl,
      @JsonKey(name: 'web_icon_url') this.webIconUrl,
      @JsonKey(name: 'formatted_created_at') required this.formattedCreatedAt,
      @JsonKey(name: 'banner_image') this.bannerImage,
      @JsonKey(name: 'icon_image') this.iconImage});

  factory _$CategoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryModelImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  @JsonKey(name: 'service_id')
  final int serviceId;
  @override
  final String? type;
  @override
  @JsonKey(name: 'url_slug')
  final String urlSlug;
  @override
  @JsonKey(name: 'vendor_id')
  final int? vendorId;
  @override
  @JsonKey(name: 'is_parent')
  final int isParent;
  @override
  @JsonKey(name: 'parent_id')
  final int? parentId;
  @override
  @JsonKey(name: 'app_icon')
  final String? appIcon;
  @override
  @JsonKey(name: 'web_icon')
  final String? webIcon;
  @override
  @JsonKey(name: 'image_alt')
  final String? imageAlt;
  @override
  @JsonKey(name: 'show_in_first_six')
  final int showInFirstSix;
  @override
  @JsonKey(name: 'is_admin_approved')
  final int isAdminApproved;
  @override
  @JsonKey(name: 'is_system_default')
  final int isSystemDefault;
  @override
  @JsonKey(name: 'min_cart_value')
  final int minCartValue;
  @override
  final int status;
  @override
  @JsonKey(name: 'created_by')
  final int createdBy;
  @override
  @JsonKey(name: 'updated_by')
  final int updatedBy;
  @override
  @JsonKey(name: 'deleted_at')
  final String? deletedAt;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  @override
  @JsonKey(name: 'app_icon_url')
  final String? appIconUrl;
  @override
  @JsonKey(name: 'web_icon_url')
  final String? webIconUrl;
  @override
  @JsonKey(name: 'formatted_created_at')
  final String formattedCreatedAt;
  @override
  @JsonKey(name: 'banner_image')
  final String? bannerImage;
  @override
  @JsonKey(name: 'icon_image')
  final String? iconImage;

  @override
  String toString() {
    return 'CategoryModel(id: $id, title: $title, serviceId: $serviceId, type: $type, urlSlug: $urlSlug, vendorId: $vendorId, isParent: $isParent, parentId: $parentId, appIcon: $appIcon, webIcon: $webIcon, imageAlt: $imageAlt, showInFirstSix: $showInFirstSix, isAdminApproved: $isAdminApproved, isSystemDefault: $isSystemDefault, minCartValue: $minCartValue, status: $status, createdBy: $createdBy, updatedBy: $updatedBy, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt, appIconUrl: $appIconUrl, webIconUrl: $webIconUrl, formattedCreatedAt: $formattedCreatedAt, bannerImage: $bannerImage, iconImage: $iconImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.urlSlug, urlSlug) || other.urlSlug == urlSlug) &&
            (identical(other.vendorId, vendorId) ||
                other.vendorId == vendorId) &&
            (identical(other.isParent, isParent) ||
                other.isParent == isParent) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.appIcon, appIcon) || other.appIcon == appIcon) &&
            (identical(other.webIcon, webIcon) || other.webIcon == webIcon) &&
            (identical(other.imageAlt, imageAlt) ||
                other.imageAlt == imageAlt) &&
            (identical(other.showInFirstSix, showInFirstSix) ||
                other.showInFirstSix == showInFirstSix) &&
            (identical(other.isAdminApproved, isAdminApproved) ||
                other.isAdminApproved == isAdminApproved) &&
            (identical(other.isSystemDefault, isSystemDefault) ||
                other.isSystemDefault == isSystemDefault) &&
            (identical(other.minCartValue, minCartValue) ||
                other.minCartValue == minCartValue) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.updatedBy, updatedBy) ||
                other.updatedBy == updatedBy) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.appIconUrl, appIconUrl) ||
                other.appIconUrl == appIconUrl) &&
            (identical(other.webIconUrl, webIconUrl) ||
                other.webIconUrl == webIconUrl) &&
            (identical(other.formattedCreatedAt, formattedCreatedAt) ||
                other.formattedCreatedAt == formattedCreatedAt) &&
            (identical(other.bannerImage, bannerImage) ||
                other.bannerImage == bannerImage) &&
            (identical(other.iconImage, iconImage) ||
                other.iconImage == iconImage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        title,
        serviceId,
        type,
        urlSlug,
        vendorId,
        isParent,
        parentId,
        appIcon,
        webIcon,
        imageAlt,
        showInFirstSix,
        isAdminApproved,
        isSystemDefault,
        minCartValue,
        status,
        createdBy,
        updatedBy,
        deletedAt,
        createdAt,
        updatedAt,
        appIconUrl,
        webIconUrl,
        formattedCreatedAt,
        bannerImage,
        iconImage
      ]);

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryModelImplCopyWith<_$CategoryModelImpl> get copyWith =>
      __$$CategoryModelImplCopyWithImpl<_$CategoryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryModelImplToJson(
      this,
    );
  }
}

abstract class _CategoryModel implements CategoryModel {
  const factory _CategoryModel(
      {required final int id,
      required final String title,
      @JsonKey(name: 'service_id') required final int serviceId,
      final String? type,
      @JsonKey(name: 'url_slug') required final String urlSlug,
      @JsonKey(name: 'vendor_id') final int? vendorId,
      @JsonKey(name: 'is_parent') required final int isParent,
      @JsonKey(name: 'parent_id') final int? parentId,
      @JsonKey(name: 'app_icon') final String? appIcon,
      @JsonKey(name: 'web_icon') final String? webIcon,
      @JsonKey(name: 'image_alt') final String? imageAlt,
      @JsonKey(name: 'show_in_first_six') required final int showInFirstSix,
      @JsonKey(name: 'is_admin_approved') required final int isAdminApproved,
      @JsonKey(name: 'is_system_default') required final int isSystemDefault,
      @JsonKey(name: 'min_cart_value') required final int minCartValue,
      required final int status,
      @JsonKey(name: 'created_by') required final int createdBy,
      @JsonKey(name: 'updated_by') required final int updatedBy,
      @JsonKey(name: 'deleted_at') final String? deletedAt,
      @JsonKey(name: 'created_at') required final String createdAt,
      @JsonKey(name: 'updated_at') required final String updatedAt,
      @JsonKey(name: 'app_icon_url') final String? appIconUrl,
      @JsonKey(name: 'web_icon_url') final String? webIconUrl,
      @JsonKey(name: 'formatted_created_at')
      required final String formattedCreatedAt,
      @JsonKey(name: 'banner_image') final String? bannerImage,
      @JsonKey(name: 'icon_image')
      final String? iconImage}) = _$CategoryModelImpl;

  factory _CategoryModel.fromJson(Map<String, dynamic> json) =
      _$CategoryModelImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  @JsonKey(name: 'service_id')
  int get serviceId;
  @override
  String? get type;
  @override
  @JsonKey(name: 'url_slug')
  String get urlSlug;
  @override
  @JsonKey(name: 'vendor_id')
  int? get vendorId;
  @override
  @JsonKey(name: 'is_parent')
  int get isParent;
  @override
  @JsonKey(name: 'parent_id')
  int? get parentId;
  @override
  @JsonKey(name: 'app_icon')
  String? get appIcon;
  @override
  @JsonKey(name: 'web_icon')
  String? get webIcon;
  @override
  @JsonKey(name: 'image_alt')
  String? get imageAlt;
  @override
  @JsonKey(name: 'show_in_first_six')
  int get showInFirstSix;
  @override
  @JsonKey(name: 'is_admin_approved')
  int get isAdminApproved;
  @override
  @JsonKey(name: 'is_system_default')
  int get isSystemDefault;
  @override
  @JsonKey(name: 'min_cart_value')
  int get minCartValue;
  @override
  int get status;
  @override
  @JsonKey(name: 'created_by')
  int get createdBy;
  @override
  @JsonKey(name: 'updated_by')
  int get updatedBy;
  @override
  @JsonKey(name: 'deleted_at')
  String? get deletedAt;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String get updatedAt;
  @override
  @JsonKey(name: 'app_icon_url')
  String? get appIconUrl;
  @override
  @JsonKey(name: 'web_icon_url')
  String? get webIconUrl;
  @override
  @JsonKey(name: 'formatted_created_at')
  String get formattedCreatedAt;
  @override
  @JsonKey(name: 'banner_image')
  String? get bannerImage;
  @override
  @JsonKey(name: 'icon_image')
  String? get iconImage;

  /// Create a copy of CategoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryModelImplCopyWith<_$CategoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
