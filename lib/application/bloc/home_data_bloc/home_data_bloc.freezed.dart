// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_data_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeDataEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDataEventCopyWith<$Res> {
  factory $HomeDataEventCopyWith(
          HomeDataEvent value, $Res Function(HomeDataEvent) then) =
      _$HomeDataEventCopyWithImpl<$Res, HomeDataEvent>;
}

/// @nodoc
class _$HomeDataEventCopyWithImpl<$Res, $Val extends HomeDataEvent>
    implements $HomeDataEventCopyWith<$Res> {
  _$HomeDataEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'HomeDataEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements HomeDataEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$GetVendorNotificationsImplCopyWith<$Res> {
  factory _$$GetVendorNotificationsImplCopyWith(
          _$GetVendorNotificationsImpl value,
          $Res Function(_$GetVendorNotificationsImpl) then) =
      __$$GetVendorNotificationsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String serviceCode});
}

/// @nodoc
class __$$GetVendorNotificationsImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$GetVendorNotificationsImpl>
    implements _$$GetVendorNotificationsImplCopyWith<$Res> {
  __$$GetVendorNotificationsImplCopyWithImpl(
      _$GetVendorNotificationsImpl _value,
      $Res Function(_$GetVendorNotificationsImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceCode = null,
  }) {
    return _then(_$GetVendorNotificationsImpl(
      serviceCode: null == serviceCode
          ? _value.serviceCode
          : serviceCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetVendorNotificationsImpl implements GetVendorNotifications {
  const _$GetVendorNotificationsImpl({required this.serviceCode});

  @override
  final String serviceCode;

  @override
  String toString() {
    return 'HomeDataEvent.getVendorNotifications(serviceCode: $serviceCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetVendorNotificationsImpl &&
            (identical(other.serviceCode, serviceCode) ||
                other.serviceCode == serviceCode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, serviceCode);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetVendorNotificationsImplCopyWith<_$GetVendorNotificationsImpl>
      get copyWith => __$$GetVendorNotificationsImplCopyWithImpl<
          _$GetVendorNotificationsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
  }) {
    return getVendorNotifications(serviceCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
  }) {
    return getVendorNotifications?.call(serviceCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    required TResult orElse(),
  }) {
    if (getVendorNotifications != null) {
      return getVendorNotifications(serviceCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
  }) {
    return getVendorNotifications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
  }) {
    return getVendorNotifications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    required TResult orElse(),
  }) {
    if (getVendorNotifications != null) {
      return getVendorNotifications(this);
    }
    return orElse();
  }
}

abstract class GetVendorNotifications implements HomeDataEvent {
  const factory GetVendorNotifications({required final String serviceCode}) =
      _$GetVendorNotificationsImpl;

  String get serviceCode;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetVendorNotificationsImplCopyWith<_$GetVendorNotificationsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HomeDataState {
  HomeDataStatus get status => throw _privateConstructorUsedError;
  List<VendorOrderNotificationModel> get vendorNotifications =>
      throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of HomeDataState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeDataStateCopyWith<HomeDataState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDataStateCopyWith<$Res> {
  factory $HomeDataStateCopyWith(
          HomeDataState value, $Res Function(HomeDataState) then) =
      _$HomeDataStateCopyWithImpl<$Res, HomeDataState>;
  @useResult
  $Res call(
      {HomeDataStatus status,
      List<VendorOrderNotificationModel> vendorNotifications,
      String? errorMessage});
}

/// @nodoc
class _$HomeDataStateCopyWithImpl<$Res, $Val extends HomeDataState>
    implements $HomeDataStateCopyWith<$Res> {
  _$HomeDataStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeDataState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? vendorNotifications = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as HomeDataStatus,
      vendorNotifications: null == vendorNotifications
          ? _value.vendorNotifications
          : vendorNotifications // ignore: cast_nullable_to_non_nullable
              as List<VendorOrderNotificationModel>,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomeDataStateImplCopyWith<$Res>
    implements $HomeDataStateCopyWith<$Res> {
  factory _$$HomeDataStateImplCopyWith(
          _$HomeDataStateImpl value, $Res Function(_$HomeDataStateImpl) then) =
      __$$HomeDataStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {HomeDataStatus status,
      List<VendorOrderNotificationModel> vendorNotifications,
      String? errorMessage});
}

/// @nodoc
class __$$HomeDataStateImplCopyWithImpl<$Res>
    extends _$HomeDataStateCopyWithImpl<$Res, _$HomeDataStateImpl>
    implements _$$HomeDataStateImplCopyWith<$Res> {
  __$$HomeDataStateImplCopyWithImpl(
      _$HomeDataStateImpl _value, $Res Function(_$HomeDataStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? vendorNotifications = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$HomeDataStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as HomeDataStatus,
      vendorNotifications: null == vendorNotifications
          ? _value._vendorNotifications
          : vendorNotifications // ignore: cast_nullable_to_non_nullable
              as List<VendorOrderNotificationModel>,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$HomeDataStateImpl implements _HomeDataState {
  const _$HomeDataStateImpl(
      {this.status = HomeDataStatus.initial,
      final List<VendorOrderNotificationModel> vendorNotifications = const [],
      this.errorMessage})
      : _vendorNotifications = vendorNotifications;

  @override
  @JsonKey()
  final HomeDataStatus status;
  final List<VendorOrderNotificationModel> _vendorNotifications;
  @override
  @JsonKey()
  List<VendorOrderNotificationModel> get vendorNotifications {
    if (_vendorNotifications is EqualUnmodifiableListView)
      return _vendorNotifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vendorNotifications);
  }

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'HomeDataState(status: $status, vendorNotifications: $vendorNotifications, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeDataStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._vendorNotifications, _vendorNotifications) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status,
      const DeepCollectionEquality().hash(_vendorNotifications), errorMessage);

  /// Create a copy of HomeDataState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeDataStateImplCopyWith<_$HomeDataStateImpl> get copyWith =>
      __$$HomeDataStateImplCopyWithImpl<_$HomeDataStateImpl>(this, _$identity);
}

abstract class _HomeDataState implements HomeDataState {
  const factory _HomeDataState(
      {final HomeDataStatus status,
      final List<VendorOrderNotificationModel> vendorNotifications,
      final String? errorMessage}) = _$HomeDataStateImpl;

  @override
  HomeDataStatus get status;
  @override
  List<VendorOrderNotificationModel> get vendorNotifications;
  @override
  String? get errorMessage;

  /// Create a copy of HomeDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeDataStateImplCopyWith<_$HomeDataStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
