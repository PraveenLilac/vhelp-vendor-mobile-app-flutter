// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProfileEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String serviceCode, int id) fetchVendorReviews,
    required TResult Function() fetchNotifications,
    required TResult Function() fetchLoggedVendorDetails,
    required TResult Function() fetchVendorTransactionReport,
    required TResult Function(String deviceId) logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String serviceCode, int id)? fetchVendorReviews,
    TResult? Function()? fetchNotifications,
    TResult? Function()? fetchLoggedVendorDetails,
    TResult? Function()? fetchVendorTransactionReport,
    TResult? Function(String deviceId)? logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String serviceCode, int id)? fetchVendorReviews,
    TResult Function()? fetchNotifications,
    TResult Function()? fetchLoggedVendorDetails,
    TResult Function()? fetchVendorTransactionReport,
    TResult Function(String deviceId)? logout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchVendorReviews value) fetchVendorReviews,
    required TResult Function(FetchNotifications value) fetchNotifications,
    required TResult Function(FetchLoggedVendorDetails value)
        fetchLoggedVendorDetails,
    required TResult Function(FetchVendorTransactionReport value)
        fetchVendorTransactionReport,
    required TResult Function(LogoutRequested value) logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult? Function(FetchNotifications value)? fetchNotifications,
    TResult? Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult? Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult? Function(LogoutRequested value)? logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult Function(FetchNotifications value)? fetchNotifications,
    TResult Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult Function(LogoutRequested value)? logout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileEventCopyWith<$Res> {
  factory $ProfileEventCopyWith(
          ProfileEvent value, $Res Function(ProfileEvent) then) =
      _$ProfileEventCopyWithImpl<$Res, ProfileEvent>;
}

/// @nodoc
class _$ProfileEventCopyWithImpl<$Res, $Val extends ProfileEvent>
    implements $ProfileEventCopyWith<$Res> {
  _$ProfileEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$FetchVendorReviewsImplCopyWith<$Res> {
  factory _$$FetchVendorReviewsImplCopyWith(_$FetchVendorReviewsImpl value,
          $Res Function(_$FetchVendorReviewsImpl) then) =
      __$$FetchVendorReviewsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String serviceCode, int id});
}

/// @nodoc
class __$$FetchVendorReviewsImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$FetchVendorReviewsImpl>
    implements _$$FetchVendorReviewsImplCopyWith<$Res> {
  __$$FetchVendorReviewsImplCopyWithImpl(_$FetchVendorReviewsImpl _value,
      $Res Function(_$FetchVendorReviewsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceCode = null,
    Object? id = null,
  }) {
    return _then(_$FetchVendorReviewsImpl(
      serviceCode: null == serviceCode
          ? _value.serviceCode
          : serviceCode // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$FetchVendorReviewsImpl implements FetchVendorReviews {
  const _$FetchVendorReviewsImpl({required this.serviceCode, required this.id});

  @override
  final String serviceCode;
  @override
  final int id;

  @override
  String toString() {
    return 'ProfileEvent.fetchVendorReviews(serviceCode: $serviceCode, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchVendorReviewsImpl &&
            (identical(other.serviceCode, serviceCode) ||
                other.serviceCode == serviceCode) &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, serviceCode, id);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchVendorReviewsImplCopyWith<_$FetchVendorReviewsImpl> get copyWith =>
      __$$FetchVendorReviewsImplCopyWithImpl<_$FetchVendorReviewsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String serviceCode, int id) fetchVendorReviews,
    required TResult Function() fetchNotifications,
    required TResult Function() fetchLoggedVendorDetails,
    required TResult Function() fetchVendorTransactionReport,
    required TResult Function(String deviceId) logout,
  }) {
    return fetchVendorReviews(serviceCode, id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String serviceCode, int id)? fetchVendorReviews,
    TResult? Function()? fetchNotifications,
    TResult? Function()? fetchLoggedVendorDetails,
    TResult? Function()? fetchVendorTransactionReport,
    TResult? Function(String deviceId)? logout,
  }) {
    return fetchVendorReviews?.call(serviceCode, id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String serviceCode, int id)? fetchVendorReviews,
    TResult Function()? fetchNotifications,
    TResult Function()? fetchLoggedVendorDetails,
    TResult Function()? fetchVendorTransactionReport,
    TResult Function(String deviceId)? logout,
    required TResult orElse(),
  }) {
    if (fetchVendorReviews != null) {
      return fetchVendorReviews(serviceCode, id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchVendorReviews value) fetchVendorReviews,
    required TResult Function(FetchNotifications value) fetchNotifications,
    required TResult Function(FetchLoggedVendorDetails value)
        fetchLoggedVendorDetails,
    required TResult Function(FetchVendorTransactionReport value)
        fetchVendorTransactionReport,
    required TResult Function(LogoutRequested value) logout,
  }) {
    return fetchVendorReviews(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult? Function(FetchNotifications value)? fetchNotifications,
    TResult? Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult? Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult? Function(LogoutRequested value)? logout,
  }) {
    return fetchVendorReviews?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult Function(FetchNotifications value)? fetchNotifications,
    TResult Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult Function(LogoutRequested value)? logout,
    required TResult orElse(),
  }) {
    if (fetchVendorReviews != null) {
      return fetchVendorReviews(this);
    }
    return orElse();
  }
}

abstract class FetchVendorReviews implements ProfileEvent {
  const factory FetchVendorReviews(
      {required final String serviceCode,
      required final int id}) = _$FetchVendorReviewsImpl;

  String get serviceCode;
  int get id;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchVendorReviewsImplCopyWith<_$FetchVendorReviewsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FetchNotificationsImplCopyWith<$Res> {
  factory _$$FetchNotificationsImplCopyWith(_$FetchNotificationsImpl value,
          $Res Function(_$FetchNotificationsImpl) then) =
      __$$FetchNotificationsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchNotificationsImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$FetchNotificationsImpl>
    implements _$$FetchNotificationsImplCopyWith<$Res> {
  __$$FetchNotificationsImplCopyWithImpl(_$FetchNotificationsImpl _value,
      $Res Function(_$FetchNotificationsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchNotificationsImpl implements FetchNotifications {
  const _$FetchNotificationsImpl();

  @override
  String toString() {
    return 'ProfileEvent.fetchNotifications()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FetchNotificationsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String serviceCode, int id) fetchVendorReviews,
    required TResult Function() fetchNotifications,
    required TResult Function() fetchLoggedVendorDetails,
    required TResult Function() fetchVendorTransactionReport,
    required TResult Function(String deviceId) logout,
  }) {
    return fetchNotifications();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String serviceCode, int id)? fetchVendorReviews,
    TResult? Function()? fetchNotifications,
    TResult? Function()? fetchLoggedVendorDetails,
    TResult? Function()? fetchVendorTransactionReport,
    TResult? Function(String deviceId)? logout,
  }) {
    return fetchNotifications?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String serviceCode, int id)? fetchVendorReviews,
    TResult Function()? fetchNotifications,
    TResult Function()? fetchLoggedVendorDetails,
    TResult Function()? fetchVendorTransactionReport,
    TResult Function(String deviceId)? logout,
    required TResult orElse(),
  }) {
    if (fetchNotifications != null) {
      return fetchNotifications();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchVendorReviews value) fetchVendorReviews,
    required TResult Function(FetchNotifications value) fetchNotifications,
    required TResult Function(FetchLoggedVendorDetails value)
        fetchLoggedVendorDetails,
    required TResult Function(FetchVendorTransactionReport value)
        fetchVendorTransactionReport,
    required TResult Function(LogoutRequested value) logout,
  }) {
    return fetchNotifications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult? Function(FetchNotifications value)? fetchNotifications,
    TResult? Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult? Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult? Function(LogoutRequested value)? logout,
  }) {
    return fetchNotifications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult Function(FetchNotifications value)? fetchNotifications,
    TResult Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult Function(LogoutRequested value)? logout,
    required TResult orElse(),
  }) {
    if (fetchNotifications != null) {
      return fetchNotifications(this);
    }
    return orElse();
  }
}

abstract class FetchNotifications implements ProfileEvent {
  const factory FetchNotifications() = _$FetchNotificationsImpl;
}

/// @nodoc
abstract class _$$FetchLoggedVendorDetailsImplCopyWith<$Res> {
  factory _$$FetchLoggedVendorDetailsImplCopyWith(
          _$FetchLoggedVendorDetailsImpl value,
          $Res Function(_$FetchLoggedVendorDetailsImpl) then) =
      __$$FetchLoggedVendorDetailsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchLoggedVendorDetailsImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$FetchLoggedVendorDetailsImpl>
    implements _$$FetchLoggedVendorDetailsImplCopyWith<$Res> {
  __$$FetchLoggedVendorDetailsImplCopyWithImpl(
      _$FetchLoggedVendorDetailsImpl _value,
      $Res Function(_$FetchLoggedVendorDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchLoggedVendorDetailsImpl implements FetchLoggedVendorDetails {
  const _$FetchLoggedVendorDetailsImpl();

  @override
  String toString() {
    return 'ProfileEvent.fetchLoggedVendorDetails()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchLoggedVendorDetailsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String serviceCode, int id) fetchVendorReviews,
    required TResult Function() fetchNotifications,
    required TResult Function() fetchLoggedVendorDetails,
    required TResult Function() fetchVendorTransactionReport,
    required TResult Function(String deviceId) logout,
  }) {
    return fetchLoggedVendorDetails();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String serviceCode, int id)? fetchVendorReviews,
    TResult? Function()? fetchNotifications,
    TResult? Function()? fetchLoggedVendorDetails,
    TResult? Function()? fetchVendorTransactionReport,
    TResult? Function(String deviceId)? logout,
  }) {
    return fetchLoggedVendorDetails?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String serviceCode, int id)? fetchVendorReviews,
    TResult Function()? fetchNotifications,
    TResult Function()? fetchLoggedVendorDetails,
    TResult Function()? fetchVendorTransactionReport,
    TResult Function(String deviceId)? logout,
    required TResult orElse(),
  }) {
    if (fetchLoggedVendorDetails != null) {
      return fetchLoggedVendorDetails();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchVendorReviews value) fetchVendorReviews,
    required TResult Function(FetchNotifications value) fetchNotifications,
    required TResult Function(FetchLoggedVendorDetails value)
        fetchLoggedVendorDetails,
    required TResult Function(FetchVendorTransactionReport value)
        fetchVendorTransactionReport,
    required TResult Function(LogoutRequested value) logout,
  }) {
    return fetchLoggedVendorDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult? Function(FetchNotifications value)? fetchNotifications,
    TResult? Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult? Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult? Function(LogoutRequested value)? logout,
  }) {
    return fetchLoggedVendorDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult Function(FetchNotifications value)? fetchNotifications,
    TResult Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult Function(LogoutRequested value)? logout,
    required TResult orElse(),
  }) {
    if (fetchLoggedVendorDetails != null) {
      return fetchLoggedVendorDetails(this);
    }
    return orElse();
  }
}

abstract class FetchLoggedVendorDetails implements ProfileEvent {
  const factory FetchLoggedVendorDetails() = _$FetchLoggedVendorDetailsImpl;
}

/// @nodoc
abstract class _$$FetchVendorTransactionReportImplCopyWith<$Res> {
  factory _$$FetchVendorTransactionReportImplCopyWith(
          _$FetchVendorTransactionReportImpl value,
          $Res Function(_$FetchVendorTransactionReportImpl) then) =
      __$$FetchVendorTransactionReportImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchVendorTransactionReportImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$FetchVendorTransactionReportImpl>
    implements _$$FetchVendorTransactionReportImplCopyWith<$Res> {
  __$$FetchVendorTransactionReportImplCopyWithImpl(
      _$FetchVendorTransactionReportImpl _value,
      $Res Function(_$FetchVendorTransactionReportImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchVendorTransactionReportImpl
    implements FetchVendorTransactionReport {
  const _$FetchVendorTransactionReportImpl();

  @override
  String toString() {
    return 'ProfileEvent.fetchVendorTransactionReport()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchVendorTransactionReportImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String serviceCode, int id) fetchVendorReviews,
    required TResult Function() fetchNotifications,
    required TResult Function() fetchLoggedVendorDetails,
    required TResult Function() fetchVendorTransactionReport,
    required TResult Function(String deviceId) logout,
  }) {
    return fetchVendorTransactionReport();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String serviceCode, int id)? fetchVendorReviews,
    TResult? Function()? fetchNotifications,
    TResult? Function()? fetchLoggedVendorDetails,
    TResult? Function()? fetchVendorTransactionReport,
    TResult? Function(String deviceId)? logout,
  }) {
    return fetchVendorTransactionReport?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String serviceCode, int id)? fetchVendorReviews,
    TResult Function()? fetchNotifications,
    TResult Function()? fetchLoggedVendorDetails,
    TResult Function()? fetchVendorTransactionReport,
    TResult Function(String deviceId)? logout,
    required TResult orElse(),
  }) {
    if (fetchVendorTransactionReport != null) {
      return fetchVendorTransactionReport();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchVendorReviews value) fetchVendorReviews,
    required TResult Function(FetchNotifications value) fetchNotifications,
    required TResult Function(FetchLoggedVendorDetails value)
        fetchLoggedVendorDetails,
    required TResult Function(FetchVendorTransactionReport value)
        fetchVendorTransactionReport,
    required TResult Function(LogoutRequested value) logout,
  }) {
    return fetchVendorTransactionReport(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult? Function(FetchNotifications value)? fetchNotifications,
    TResult? Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult? Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult? Function(LogoutRequested value)? logout,
  }) {
    return fetchVendorTransactionReport?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult Function(FetchNotifications value)? fetchNotifications,
    TResult Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult Function(LogoutRequested value)? logout,
    required TResult orElse(),
  }) {
    if (fetchVendorTransactionReport != null) {
      return fetchVendorTransactionReport(this);
    }
    return orElse();
  }
}

abstract class FetchVendorTransactionReport implements ProfileEvent {
  const factory FetchVendorTransactionReport() =
      _$FetchVendorTransactionReportImpl;
}

/// @nodoc
abstract class _$$LogoutRequestedImplCopyWith<$Res> {
  factory _$$LogoutRequestedImplCopyWith(_$LogoutRequestedImpl value,
          $Res Function(_$LogoutRequestedImpl) then) =
      __$$LogoutRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String deviceId});
}

/// @nodoc
class __$$LogoutRequestedImplCopyWithImpl<$Res>
    extends _$ProfileEventCopyWithImpl<$Res, _$LogoutRequestedImpl>
    implements _$$LogoutRequestedImplCopyWith<$Res> {
  __$$LogoutRequestedImplCopyWithImpl(
      _$LogoutRequestedImpl _value, $Res Function(_$LogoutRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
  }) {
    return _then(_$LogoutRequestedImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LogoutRequestedImpl implements LogoutRequested {
  const _$LogoutRequestedImpl({required this.deviceId});

  @override
  final String deviceId;

  @override
  String toString() {
    return 'ProfileEvent.logout(deviceId: $deviceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogoutRequestedImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, deviceId);

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LogoutRequestedImplCopyWith<_$LogoutRequestedImpl> get copyWith =>
      __$$LogoutRequestedImplCopyWithImpl<_$LogoutRequestedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String serviceCode, int id) fetchVendorReviews,
    required TResult Function() fetchNotifications,
    required TResult Function() fetchLoggedVendorDetails,
    required TResult Function() fetchVendorTransactionReport,
    required TResult Function(String deviceId) logout,
  }) {
    return logout(deviceId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String serviceCode, int id)? fetchVendorReviews,
    TResult? Function()? fetchNotifications,
    TResult? Function()? fetchLoggedVendorDetails,
    TResult? Function()? fetchVendorTransactionReport,
    TResult? Function(String deviceId)? logout,
  }) {
    return logout?.call(deviceId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String serviceCode, int id)? fetchVendorReviews,
    TResult Function()? fetchNotifications,
    TResult Function()? fetchLoggedVendorDetails,
    TResult Function()? fetchVendorTransactionReport,
    TResult Function(String deviceId)? logout,
    required TResult orElse(),
  }) {
    if (logout != null) {
      return logout(deviceId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchVendorReviews value) fetchVendorReviews,
    required TResult Function(FetchNotifications value) fetchNotifications,
    required TResult Function(FetchLoggedVendorDetails value)
        fetchLoggedVendorDetails,
    required TResult Function(FetchVendorTransactionReport value)
        fetchVendorTransactionReport,
    required TResult Function(LogoutRequested value) logout,
  }) {
    return logout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult? Function(FetchNotifications value)? fetchNotifications,
    TResult? Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult? Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult? Function(LogoutRequested value)? logout,
  }) {
    return logout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchVendorReviews value)? fetchVendorReviews,
    TResult Function(FetchNotifications value)? fetchNotifications,
    TResult Function(FetchLoggedVendorDetails value)? fetchLoggedVendorDetails,
    TResult Function(FetchVendorTransactionReport value)?
        fetchVendorTransactionReport,
    TResult Function(LogoutRequested value)? logout,
    required TResult orElse(),
  }) {
    if (logout != null) {
      return logout(this);
    }
    return orElse();
  }
}

abstract class LogoutRequested implements ProfileEvent {
  const factory LogoutRequested({required final String deviceId}) =
      _$LogoutRequestedImpl;

  String get deviceId;

  /// Create a copy of ProfileEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LogoutRequestedImplCopyWith<_$LogoutRequestedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ProfileState {
  bool get loading => throw _privateConstructorUsedError;
  List<VendorReview> get reviews => throw _privateConstructorUsedError;
  String? get failureMessage => throw _privateConstructorUsedError;
  bool get notificationsLoading => throw _privateConstructorUsedError;
  String? get notificationsFailure => throw _privateConstructorUsedError;
  Map<String, List<AppNotification>> get notificationsGrouped =>
      throw _privateConstructorUsedError;
  LoggedVendorDetails? get loggedVendorDetails =>
      throw _privateConstructorUsedError;
  List<VendorTransactionItem> get transactions =>
      throw _privateConstructorUsedError;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileStateCopyWith<ProfileState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
          ProfileState value, $Res Function(ProfileState) then) =
      _$ProfileStateCopyWithImpl<$Res, ProfileState>;
  @useResult
  $Res call(
      {bool loading,
      List<VendorReview> reviews,
      String? failureMessage,
      bool notificationsLoading,
      String? notificationsFailure,
      Map<String, List<AppNotification>> notificationsGrouped,
      LoggedVendorDetails? loggedVendorDetails,
      List<VendorTransactionItem> transactions});
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res, $Val extends ProfileState>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? reviews = null,
    Object? failureMessage = freezed,
    Object? notificationsLoading = null,
    Object? notificationsFailure = freezed,
    Object? notificationsGrouped = null,
    Object? loggedVendorDetails = freezed,
    Object? transactions = null,
  }) {
    return _then(_value.copyWith(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      reviews: null == reviews
          ? _value.reviews
          : reviews // ignore: cast_nullable_to_non_nullable
              as List<VendorReview>,
      failureMessage: freezed == failureMessage
          ? _value.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      notificationsLoading: null == notificationsLoading
          ? _value.notificationsLoading
          : notificationsLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationsFailure: freezed == notificationsFailure
          ? _value.notificationsFailure
          : notificationsFailure // ignore: cast_nullable_to_non_nullable
              as String?,
      notificationsGrouped: null == notificationsGrouped
          ? _value.notificationsGrouped
          : notificationsGrouped // ignore: cast_nullable_to_non_nullable
              as Map<String, List<AppNotification>>,
      loggedVendorDetails: freezed == loggedVendorDetails
          ? _value.loggedVendorDetails
          : loggedVendorDetails // ignore: cast_nullable_to_non_nullable
              as LoggedVendorDetails?,
      transactions: null == transactions
          ? _value.transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as List<VendorTransactionItem>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileStateImplCopyWith<$Res>
    implements $ProfileStateCopyWith<$Res> {
  factory _$$ProfileStateImplCopyWith(
          _$ProfileStateImpl value, $Res Function(_$ProfileStateImpl) then) =
      __$$ProfileStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      List<VendorReview> reviews,
      String? failureMessage,
      bool notificationsLoading,
      String? notificationsFailure,
      Map<String, List<AppNotification>> notificationsGrouped,
      LoggedVendorDetails? loggedVendorDetails,
      List<VendorTransactionItem> transactions});
}

/// @nodoc
class __$$ProfileStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$ProfileStateImpl>
    implements _$$ProfileStateImplCopyWith<$Res> {
  __$$ProfileStateImplCopyWithImpl(
      _$ProfileStateImpl _value, $Res Function(_$ProfileStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? reviews = null,
    Object? failureMessage = freezed,
    Object? notificationsLoading = null,
    Object? notificationsFailure = freezed,
    Object? notificationsGrouped = null,
    Object? loggedVendorDetails = freezed,
    Object? transactions = null,
  }) {
    return _then(_$ProfileStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      reviews: null == reviews
          ? _value._reviews
          : reviews // ignore: cast_nullable_to_non_nullable
              as List<VendorReview>,
      failureMessage: freezed == failureMessage
          ? _value.failureMessage
          : failureMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      notificationsLoading: null == notificationsLoading
          ? _value.notificationsLoading
          : notificationsLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      notificationsFailure: freezed == notificationsFailure
          ? _value.notificationsFailure
          : notificationsFailure // ignore: cast_nullable_to_non_nullable
              as String?,
      notificationsGrouped: null == notificationsGrouped
          ? _value._notificationsGrouped
          : notificationsGrouped // ignore: cast_nullable_to_non_nullable
              as Map<String, List<AppNotification>>,
      loggedVendorDetails: freezed == loggedVendorDetails
          ? _value.loggedVendorDetails
          : loggedVendorDetails // ignore: cast_nullable_to_non_nullable
              as LoggedVendorDetails?,
      transactions: null == transactions
          ? _value._transactions
          : transactions // ignore: cast_nullable_to_non_nullable
              as List<VendorTransactionItem>,
    ));
  }
}

/// @nodoc

class _$ProfileStateImpl implements _ProfileState {
  const _$ProfileStateImpl(
      {required this.loading,
      required final List<VendorReview> reviews,
      this.failureMessage,
      required this.notificationsLoading,
      this.notificationsFailure,
      required final Map<String, List<AppNotification>> notificationsGrouped,
      this.loggedVendorDetails,
      required final List<VendorTransactionItem> transactions})
      : _reviews = reviews,
        _notificationsGrouped = notificationsGrouped,
        _transactions = transactions;

  @override
  final bool loading;
  final List<VendorReview> _reviews;
  @override
  List<VendorReview> get reviews {
    if (_reviews is EqualUnmodifiableListView) return _reviews;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reviews);
  }

  @override
  final String? failureMessage;
  @override
  final bool notificationsLoading;
  @override
  final String? notificationsFailure;
  final Map<String, List<AppNotification>> _notificationsGrouped;
  @override
  Map<String, List<AppNotification>> get notificationsGrouped {
    if (_notificationsGrouped is EqualUnmodifiableMapView)
      return _notificationsGrouped;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_notificationsGrouped);
  }

  @override
  final LoggedVendorDetails? loggedVendorDetails;
  final List<VendorTransactionItem> _transactions;
  @override
  List<VendorTransactionItem> get transactions {
    if (_transactions is EqualUnmodifiableListView) return _transactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transactions);
  }

  @override
  String toString() {
    return 'ProfileState(loading: $loading, reviews: $reviews, failureMessage: $failureMessage, notificationsLoading: $notificationsLoading, notificationsFailure: $notificationsFailure, notificationsGrouped: $notificationsGrouped, loggedVendorDetails: $loggedVendorDetails, transactions: $transactions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            const DeepCollectionEquality().equals(other._reviews, _reviews) &&
            (identical(other.failureMessage, failureMessage) ||
                other.failureMessage == failureMessage) &&
            (identical(other.notificationsLoading, notificationsLoading) ||
                other.notificationsLoading == notificationsLoading) &&
            (identical(other.notificationsFailure, notificationsFailure) ||
                other.notificationsFailure == notificationsFailure) &&
            const DeepCollectionEquality()
                .equals(other._notificationsGrouped, _notificationsGrouped) &&
            (identical(other.loggedVendorDetails, loggedVendorDetails) ||
                other.loggedVendorDetails == loggedVendorDetails) &&
            const DeepCollectionEquality()
                .equals(other._transactions, _transactions));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      const DeepCollectionEquality().hash(_reviews),
      failureMessage,
      notificationsLoading,
      notificationsFailure,
      const DeepCollectionEquality().hash(_notificationsGrouped),
      loggedVendorDetails,
      const DeepCollectionEquality().hash(_transactions));

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileStateImplCopyWith<_$ProfileStateImpl> get copyWith =>
      __$$ProfileStateImplCopyWithImpl<_$ProfileStateImpl>(this, _$identity);
}

abstract class _ProfileState implements ProfileState {
  const factory _ProfileState(
      {required final bool loading,
      required final List<VendorReview> reviews,
      final String? failureMessage,
      required final bool notificationsLoading,
      final String? notificationsFailure,
      required final Map<String, List<AppNotification>> notificationsGrouped,
      final LoggedVendorDetails? loggedVendorDetails,
      required final List<VendorTransactionItem>
          transactions}) = _$ProfileStateImpl;

  @override
  bool get loading;
  @override
  List<VendorReview> get reviews;
  @override
  String? get failureMessage;
  @override
  bool get notificationsLoading;
  @override
  String? get notificationsFailure;
  @override
  Map<String, List<AppNotification>> get notificationsGrouped;
  @override
  LoggedVendorDetails? get loggedVendorDetails;
  @override
  List<VendorTransactionItem> get transactions;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileStateImplCopyWith<_$ProfileStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
