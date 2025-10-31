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
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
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
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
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
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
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
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return getVendorNotifications(serviceCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return getVendorNotifications?.call(serviceCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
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
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return getVendorNotifications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return getVendorNotifications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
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
abstract class _$$GetOrderCountsImplCopyWith<$Res> {
  factory _$$GetOrderCountsImplCopyWith(_$GetOrderCountsImpl value,
          $Res Function(_$GetOrderCountsImpl) then) =
      __$$GetOrderCountsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String serviceCode});
}

/// @nodoc
class __$$GetOrderCountsImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$GetOrderCountsImpl>
    implements _$$GetOrderCountsImplCopyWith<$Res> {
  __$$GetOrderCountsImplCopyWithImpl(
      _$GetOrderCountsImpl _value, $Res Function(_$GetOrderCountsImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serviceCode = null,
  }) {
    return _then(_$GetOrderCountsImpl(
      serviceCode: null == serviceCode
          ? _value.serviceCode
          : serviceCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetOrderCountsImpl implements GetOrderCounts {
  const _$GetOrderCountsImpl({required this.serviceCode});

  @override
  final String serviceCode;

  @override
  String toString() {
    return 'HomeDataEvent.getOrderCounts(serviceCode: $serviceCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOrderCountsImpl &&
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
  _$$GetOrderCountsImplCopyWith<_$GetOrderCountsImpl> get copyWith =>
      __$$GetOrderCountsImplCopyWithImpl<_$GetOrderCountsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return getOrderCounts(serviceCode);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return getOrderCounts?.call(serviceCode);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (getOrderCounts != null) {
      return getOrderCounts(serviceCode);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return getOrderCounts(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return getOrderCounts?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (getOrderCounts != null) {
      return getOrderCounts(this);
    }
    return orElse();
  }
}

abstract class GetOrderCounts implements HomeDataEvent {
  const factory GetOrderCounts({required final String serviceCode}) =
      _$GetOrderCountsImpl;

  String get serviceCode;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetOrderCountsImplCopyWith<_$GetOrderCountsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VendorAcceptOrRejectOrderImplCopyWith<$Res> {
  factory _$$VendorAcceptOrRejectOrderImplCopyWith(
          _$VendorAcceptOrRejectOrderImpl value,
          $Res Function(_$VendorAcceptOrRejectOrderImpl) then) =
      __$$VendorAcceptOrRejectOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String orderNotificationId, String orderId, String action});
}

/// @nodoc
class __$$VendorAcceptOrRejectOrderImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$VendorAcceptOrRejectOrderImpl>
    implements _$$VendorAcceptOrRejectOrderImplCopyWith<$Res> {
  __$$VendorAcceptOrRejectOrderImplCopyWithImpl(
      _$VendorAcceptOrRejectOrderImpl _value,
      $Res Function(_$VendorAcceptOrRejectOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderNotificationId = null,
    Object? orderId = null,
    Object? action = null,
  }) {
    return _then(_$VendorAcceptOrRejectOrderImpl(
      orderNotificationId: null == orderNotificationId
          ? _value.orderNotificationId
          : orderNotificationId // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VendorAcceptOrRejectOrderImpl implements VendorAcceptOrRejectOrder {
  const _$VendorAcceptOrRejectOrderImpl(
      {required this.orderNotificationId,
      required this.orderId,
      required this.action});

  @override
  final String orderNotificationId;
  @override
  final String orderId;
  @override
  final String action;

  @override
  String toString() {
    return 'HomeDataEvent.vendorAcceptOrRejectOrder(orderNotificationId: $orderNotificationId, orderId: $orderId, action: $action)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VendorAcceptOrRejectOrderImpl &&
            (identical(other.orderNotificationId, orderNotificationId) ||
                other.orderNotificationId == orderNotificationId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.action, action) || other.action == action));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, orderNotificationId, orderId, action);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VendorAcceptOrRejectOrderImplCopyWith<_$VendorAcceptOrRejectOrderImpl>
      get copyWith => __$$VendorAcceptOrRejectOrderImplCopyWithImpl<
          _$VendorAcceptOrRejectOrderImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return vendorAcceptOrRejectOrder(orderNotificationId, orderId, action);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return vendorAcceptOrRejectOrder?.call(
        orderNotificationId, orderId, action);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (vendorAcceptOrRejectOrder != null) {
      return vendorAcceptOrRejectOrder(orderNotificationId, orderId, action);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return vendorAcceptOrRejectOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return vendorAcceptOrRejectOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (vendorAcceptOrRejectOrder != null) {
      return vendorAcceptOrRejectOrder(this);
    }
    return orElse();
  }
}

abstract class VendorAcceptOrRejectOrder implements HomeDataEvent {
  const factory VendorAcceptOrRejectOrder(
      {required final String orderNotificationId,
      required final String orderId,
      required final String action}) = _$VendorAcceptOrRejectOrderImpl;

  String get orderNotificationId;
  String get orderId;
  String get action;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VendorAcceptOrRejectOrderImplCopyWith<_$VendorAcceptOrRejectOrderImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetVendorMyOrdersImplCopyWith<$Res> {
  factory _$$GetVendorMyOrdersImplCopyWith(_$GetVendorMyOrdersImpl value,
          $Res Function(_$GetVendorMyOrdersImpl) then) =
      __$$GetVendorMyOrdersImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String status});
}

/// @nodoc
class __$$GetVendorMyOrdersImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$GetVendorMyOrdersImpl>
    implements _$$GetVendorMyOrdersImplCopyWith<$Res> {
  __$$GetVendorMyOrdersImplCopyWithImpl(_$GetVendorMyOrdersImpl _value,
      $Res Function(_$GetVendorMyOrdersImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
  }) {
    return _then(_$GetVendorMyOrdersImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetVendorMyOrdersImpl implements GetVendorMyOrders {
  const _$GetVendorMyOrdersImpl({required this.status});

  @override
  final String status;

  @override
  String toString() {
    return 'HomeDataEvent.getVendorMyOrders(status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetVendorMyOrdersImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetVendorMyOrdersImplCopyWith<_$GetVendorMyOrdersImpl> get copyWith =>
      __$$GetVendorMyOrdersImplCopyWithImpl<_$GetVendorMyOrdersImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return getVendorMyOrders(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return getVendorMyOrders?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (getVendorMyOrders != null) {
      return getVendorMyOrders(status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return getVendorMyOrders(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return getVendorMyOrders?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (getVendorMyOrders != null) {
      return getVendorMyOrders(this);
    }
    return orElse();
  }
}

abstract class GetVendorMyOrders implements HomeDataEvent {
  const factory GetVendorMyOrders({required final String status}) =
      _$GetVendorMyOrdersImpl;

  String get status;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetVendorMyOrdersImplCopyWith<_$GetVendorMyOrdersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FinishVendorOrderImplCopyWith<$Res> {
  factory _$$FinishVendorOrderImplCopyWith(_$FinishVendorOrderImpl value,
          $Res Function(_$FinishVendorOrderImpl) then) =
      __$$FinishVendorOrderImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String orderNumber, String workEndTime});
}

/// @nodoc
class __$$FinishVendorOrderImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$FinishVendorOrderImpl>
    implements _$$FinishVendorOrderImplCopyWith<$Res> {
  __$$FinishVendorOrderImplCopyWithImpl(_$FinishVendorOrderImpl _value,
      $Res Function(_$FinishVendorOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderNumber = null,
    Object? workEndTime = null,
  }) {
    return _then(_$FinishVendorOrderImpl(
      orderNumber: null == orderNumber
          ? _value.orderNumber
          : orderNumber // ignore: cast_nullable_to_non_nullable
              as String,
      workEndTime: null == workEndTime
          ? _value.workEndTime
          : workEndTime // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$FinishVendorOrderImpl implements FinishVendorOrder {
  const _$FinishVendorOrderImpl(
      {required this.orderNumber, required this.workEndTime});

  @override
  final String orderNumber;
  @override
  final String workEndTime;

  @override
  String toString() {
    return 'HomeDataEvent.finishVendorOrder(orderNumber: $orderNumber, workEndTime: $workEndTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinishVendorOrderImpl &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.workEndTime, workEndTime) ||
                other.workEndTime == workEndTime));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderNumber, workEndTime);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinishVendorOrderImplCopyWith<_$FinishVendorOrderImpl> get copyWith =>
      __$$FinishVendorOrderImplCopyWithImpl<_$FinishVendorOrderImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return finishVendorOrder(orderNumber, workEndTime);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return finishVendorOrder?.call(orderNumber, workEndTime);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (finishVendorOrder != null) {
      return finishVendorOrder(orderNumber, workEndTime);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return finishVendorOrder(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return finishVendorOrder?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (finishVendorOrder != null) {
      return finishVendorOrder(this);
    }
    return orElse();
  }
}

abstract class FinishVendorOrder implements HomeDataEvent {
  const factory FinishVendorOrder(
      {required final String orderNumber,
      required final String workEndTime}) = _$FinishVendorOrderImpl;

  String get orderNumber;
  String get workEndTime;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinishVendorOrderImplCopyWith<_$FinishVendorOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetDeliveryPartnersImplCopyWith<$Res> {
  factory _$$GetDeliveryPartnersImplCopyWith(_$GetDeliveryPartnersImpl value,
          $Res Function(_$GetDeliveryPartnersImpl) then) =
      __$$GetDeliveryPartnersImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetDeliveryPartnersImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$GetDeliveryPartnersImpl>
    implements _$$GetDeliveryPartnersImplCopyWith<$Res> {
  __$$GetDeliveryPartnersImplCopyWithImpl(_$GetDeliveryPartnersImpl _value,
      $Res Function(_$GetDeliveryPartnersImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetDeliveryPartnersImpl implements GetDeliveryPartners {
  const _$GetDeliveryPartnersImpl();

  @override
  String toString() {
    return 'HomeDataEvent.getDeliveryPartners()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetDeliveryPartnersImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return getDeliveryPartners();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return getDeliveryPartners?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (getDeliveryPartners != null) {
      return getDeliveryPartners();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return getDeliveryPartners(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return getDeliveryPartners?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (getDeliveryPartners != null) {
      return getDeliveryPartners(this);
    }
    return orElse();
  }
}

abstract class GetDeliveryPartners implements HomeDataEvent {
  const factory GetDeliveryPartners() = _$GetDeliveryPartnersImpl;
}

/// @nodoc
abstract class _$$AssignDeliveryPartnerImplCopyWith<$Res> {
  factory _$$AssignDeliveryPartnerImplCopyWith(
          _$AssignDeliveryPartnerImpl value,
          $Res Function(_$AssignDeliveryPartnerImpl) then) =
      __$$AssignDeliveryPartnerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String orderNumber, int deliveryPartnerId});
}

/// @nodoc
class __$$AssignDeliveryPartnerImplCopyWithImpl<$Res>
    extends _$HomeDataEventCopyWithImpl<$Res, _$AssignDeliveryPartnerImpl>
    implements _$$AssignDeliveryPartnerImplCopyWith<$Res> {
  __$$AssignDeliveryPartnerImplCopyWithImpl(_$AssignDeliveryPartnerImpl _value,
      $Res Function(_$AssignDeliveryPartnerImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderNumber = null,
    Object? deliveryPartnerId = null,
  }) {
    return _then(_$AssignDeliveryPartnerImpl(
      orderNumber: null == orderNumber
          ? _value.orderNumber
          : orderNumber // ignore: cast_nullable_to_non_nullable
              as String,
      deliveryPartnerId: null == deliveryPartnerId
          ? _value.deliveryPartnerId
          : deliveryPartnerId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$AssignDeliveryPartnerImpl implements AssignDeliveryPartner {
  const _$AssignDeliveryPartnerImpl(
      {required this.orderNumber, required this.deliveryPartnerId});

  @override
  final String orderNumber;
  @override
  final int deliveryPartnerId;

  @override
  String toString() {
    return 'HomeDataEvent.assignDeliveryPartner(orderNumber: $orderNumber, deliveryPartnerId: $deliveryPartnerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignDeliveryPartnerImpl &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.deliveryPartnerId, deliveryPartnerId) ||
                other.deliveryPartnerId == deliveryPartnerId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderNumber, deliveryPartnerId);

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignDeliveryPartnerImplCopyWith<_$AssignDeliveryPartnerImpl>
      get copyWith => __$$AssignDeliveryPartnerImplCopyWithImpl<
          _$AssignDeliveryPartnerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(String serviceCode) getVendorNotifications,
    required TResult Function(String serviceCode) getOrderCounts,
    required TResult Function(
            String orderNotificationId, String orderId, String action)
        vendorAcceptOrRejectOrder,
    required TResult Function(String status) getVendorMyOrders,
    required TResult Function(String orderNumber, String workEndTime)
        finishVendorOrder,
    required TResult Function() getDeliveryPartners,
    required TResult Function(String orderNumber, int deliveryPartnerId)
        assignDeliveryPartner,
  }) {
    return assignDeliveryPartner(orderNumber, deliveryPartnerId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(String serviceCode)? getVendorNotifications,
    TResult? Function(String serviceCode)? getOrderCounts,
    TResult? Function(
            String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult? Function(String status)? getVendorMyOrders,
    TResult? Function(String orderNumber, String workEndTime)?
        finishVendorOrder,
    TResult? Function()? getDeliveryPartners,
    TResult? Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
  }) {
    return assignDeliveryPartner?.call(orderNumber, deliveryPartnerId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(String serviceCode)? getVendorNotifications,
    TResult Function(String serviceCode)? getOrderCounts,
    TResult Function(String orderNotificationId, String orderId, String action)?
        vendorAcceptOrRejectOrder,
    TResult Function(String status)? getVendorMyOrders,
    TResult Function(String orderNumber, String workEndTime)? finishVendorOrder,
    TResult Function()? getDeliveryPartners,
    TResult Function(String orderNumber, int deliveryPartnerId)?
        assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (assignDeliveryPartner != null) {
      return assignDeliveryPartner(orderNumber, deliveryPartnerId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetVendorNotifications value)
        getVendorNotifications,
    required TResult Function(GetOrderCounts value) getOrderCounts,
    required TResult Function(VendorAcceptOrRejectOrder value)
        vendorAcceptOrRejectOrder,
    required TResult Function(GetVendorMyOrders value) getVendorMyOrders,
    required TResult Function(FinishVendorOrder value) finishVendorOrder,
    required TResult Function(GetDeliveryPartners value) getDeliveryPartners,
    required TResult Function(AssignDeliveryPartner value)
        assignDeliveryPartner,
  }) {
    return assignDeliveryPartner(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetVendorNotifications value)? getVendorNotifications,
    TResult? Function(GetOrderCounts value)? getOrderCounts,
    TResult? Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult? Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult? Function(FinishVendorOrder value)? finishVendorOrder,
    TResult? Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult? Function(AssignDeliveryPartner value)? assignDeliveryPartner,
  }) {
    return assignDeliveryPartner?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetVendorNotifications value)? getVendorNotifications,
    TResult Function(GetOrderCounts value)? getOrderCounts,
    TResult Function(VendorAcceptOrRejectOrder value)?
        vendorAcceptOrRejectOrder,
    TResult Function(GetVendorMyOrders value)? getVendorMyOrders,
    TResult Function(FinishVendorOrder value)? finishVendorOrder,
    TResult Function(GetDeliveryPartners value)? getDeliveryPartners,
    TResult Function(AssignDeliveryPartner value)? assignDeliveryPartner,
    required TResult orElse(),
  }) {
    if (assignDeliveryPartner != null) {
      return assignDeliveryPartner(this);
    }
    return orElse();
  }
}

abstract class AssignDeliveryPartner implements HomeDataEvent {
  const factory AssignDeliveryPartner(
      {required final String orderNumber,
      required final int deliveryPartnerId}) = _$AssignDeliveryPartnerImpl;

  String get orderNumber;
  int get deliveryPartnerId;

  /// Create a copy of HomeDataEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssignDeliveryPartnerImplCopyWith<_$AssignDeliveryPartnerImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HomeDataState {
  HomeDataStatus get status => throw _privateConstructorUsedError;
  OrderCount get orderCountsStatus => throw _privateConstructorUsedError;
  AcceptOrder get acceptOrder => throw _privateConstructorUsedError;
  List<VendorOrderNotificationModel> get vendorNotifications =>
      throw _privateConstructorUsedError;
  VendorMyOrdersStatus get vendorMyOrdersStatus =>
      throw _privateConstructorUsedError;
  List<VendorOrderListResponse> get vendorMyOrders =>
      throw _privateConstructorUsedError;
  OrderCounts? get orderCountData => throw _privateConstructorUsedError;
  String? get errorMessageOrder =>
      throw _privateConstructorUsedError; // 👇 Delivery Partner Section
  DeliveryPartnerStatus get deliveryPartnerStatus =>
      throw _privateConstructorUsedError;
  List<DeliveryPartnerModel> get deliveryPartners =>
      throw _privateConstructorUsedError; // ✅ safer than nullable
  String? get deliveryPartnerErrorMessage => throw _privateConstructorUsedError;
  FinishOrderStatus get finishOrderStatus => throw _privateConstructorUsedError;
  String? get finishOrderMessage => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  VendorAcceptOrderResponseModel? get acceptOrderResponse =>
      throw _privateConstructorUsedError;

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
      OrderCount orderCountsStatus,
      AcceptOrder acceptOrder,
      List<VendorOrderNotificationModel> vendorNotifications,
      VendorMyOrdersStatus vendorMyOrdersStatus,
      List<VendorOrderListResponse> vendorMyOrders,
      OrderCounts? orderCountData,
      String? errorMessageOrder,
      DeliveryPartnerStatus deliveryPartnerStatus,
      List<DeliveryPartnerModel> deliveryPartners,
      String? deliveryPartnerErrorMessage,
      FinishOrderStatus finishOrderStatus,
      String? finishOrderMessage,
      String? errorMessage,
      VendorAcceptOrderResponseModel? acceptOrderResponse});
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
    Object? orderCountsStatus = null,
    Object? acceptOrder = null,
    Object? vendorNotifications = null,
    Object? vendorMyOrdersStatus = null,
    Object? vendorMyOrders = null,
    Object? orderCountData = freezed,
    Object? errorMessageOrder = freezed,
    Object? deliveryPartnerStatus = null,
    Object? deliveryPartners = null,
    Object? deliveryPartnerErrorMessage = freezed,
    Object? finishOrderStatus = null,
    Object? finishOrderMessage = freezed,
    Object? errorMessage = freezed,
    Object? acceptOrderResponse = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as HomeDataStatus,
      orderCountsStatus: null == orderCountsStatus
          ? _value.orderCountsStatus
          : orderCountsStatus // ignore: cast_nullable_to_non_nullable
              as OrderCount,
      acceptOrder: null == acceptOrder
          ? _value.acceptOrder
          : acceptOrder // ignore: cast_nullable_to_non_nullable
              as AcceptOrder,
      vendorNotifications: null == vendorNotifications
          ? _value.vendorNotifications
          : vendorNotifications // ignore: cast_nullable_to_non_nullable
              as List<VendorOrderNotificationModel>,
      vendorMyOrdersStatus: null == vendorMyOrdersStatus
          ? _value.vendorMyOrdersStatus
          : vendorMyOrdersStatus // ignore: cast_nullable_to_non_nullable
              as VendorMyOrdersStatus,
      vendorMyOrders: null == vendorMyOrders
          ? _value.vendorMyOrders
          : vendorMyOrders // ignore: cast_nullable_to_non_nullable
              as List<VendorOrderListResponse>,
      orderCountData: freezed == orderCountData
          ? _value.orderCountData
          : orderCountData // ignore: cast_nullable_to_non_nullable
              as OrderCounts?,
      errorMessageOrder: freezed == errorMessageOrder
          ? _value.errorMessageOrder
          : errorMessageOrder // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryPartnerStatus: null == deliveryPartnerStatus
          ? _value.deliveryPartnerStatus
          : deliveryPartnerStatus // ignore: cast_nullable_to_non_nullable
              as DeliveryPartnerStatus,
      deliveryPartners: null == deliveryPartners
          ? _value.deliveryPartners
          : deliveryPartners // ignore: cast_nullable_to_non_nullable
              as List<DeliveryPartnerModel>,
      deliveryPartnerErrorMessage: freezed == deliveryPartnerErrorMessage
          ? _value.deliveryPartnerErrorMessage
          : deliveryPartnerErrorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      finishOrderStatus: null == finishOrderStatus
          ? _value.finishOrderStatus
          : finishOrderStatus // ignore: cast_nullable_to_non_nullable
              as FinishOrderStatus,
      finishOrderMessage: freezed == finishOrderMessage
          ? _value.finishOrderMessage
          : finishOrderMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      acceptOrderResponse: freezed == acceptOrderResponse
          ? _value.acceptOrderResponse
          : acceptOrderResponse // ignore: cast_nullable_to_non_nullable
              as VendorAcceptOrderResponseModel?,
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
      OrderCount orderCountsStatus,
      AcceptOrder acceptOrder,
      List<VendorOrderNotificationModel> vendorNotifications,
      VendorMyOrdersStatus vendorMyOrdersStatus,
      List<VendorOrderListResponse> vendorMyOrders,
      OrderCounts? orderCountData,
      String? errorMessageOrder,
      DeliveryPartnerStatus deliveryPartnerStatus,
      List<DeliveryPartnerModel> deliveryPartners,
      String? deliveryPartnerErrorMessage,
      FinishOrderStatus finishOrderStatus,
      String? finishOrderMessage,
      String? errorMessage,
      VendorAcceptOrderResponseModel? acceptOrderResponse});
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
    Object? orderCountsStatus = null,
    Object? acceptOrder = null,
    Object? vendorNotifications = null,
    Object? vendorMyOrdersStatus = null,
    Object? vendorMyOrders = null,
    Object? orderCountData = freezed,
    Object? errorMessageOrder = freezed,
    Object? deliveryPartnerStatus = null,
    Object? deliveryPartners = null,
    Object? deliveryPartnerErrorMessage = freezed,
    Object? finishOrderStatus = null,
    Object? finishOrderMessage = freezed,
    Object? errorMessage = freezed,
    Object? acceptOrderResponse = freezed,
  }) {
    return _then(_$HomeDataStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as HomeDataStatus,
      orderCountsStatus: null == orderCountsStatus
          ? _value.orderCountsStatus
          : orderCountsStatus // ignore: cast_nullable_to_non_nullable
              as OrderCount,
      acceptOrder: null == acceptOrder
          ? _value.acceptOrder
          : acceptOrder // ignore: cast_nullable_to_non_nullable
              as AcceptOrder,
      vendorNotifications: null == vendorNotifications
          ? _value._vendorNotifications
          : vendorNotifications // ignore: cast_nullable_to_non_nullable
              as List<VendorOrderNotificationModel>,
      vendorMyOrdersStatus: null == vendorMyOrdersStatus
          ? _value.vendorMyOrdersStatus
          : vendorMyOrdersStatus // ignore: cast_nullable_to_non_nullable
              as VendorMyOrdersStatus,
      vendorMyOrders: null == vendorMyOrders
          ? _value._vendorMyOrders
          : vendorMyOrders // ignore: cast_nullable_to_non_nullable
              as List<VendorOrderListResponse>,
      orderCountData: freezed == orderCountData
          ? _value.orderCountData
          : orderCountData // ignore: cast_nullable_to_non_nullable
              as OrderCounts?,
      errorMessageOrder: freezed == errorMessageOrder
          ? _value.errorMessageOrder
          : errorMessageOrder // ignore: cast_nullable_to_non_nullable
              as String?,
      deliveryPartnerStatus: null == deliveryPartnerStatus
          ? _value.deliveryPartnerStatus
          : deliveryPartnerStatus // ignore: cast_nullable_to_non_nullable
              as DeliveryPartnerStatus,
      deliveryPartners: null == deliveryPartners
          ? _value._deliveryPartners
          : deliveryPartners // ignore: cast_nullable_to_non_nullable
              as List<DeliveryPartnerModel>,
      deliveryPartnerErrorMessage: freezed == deliveryPartnerErrorMessage
          ? _value.deliveryPartnerErrorMessage
          : deliveryPartnerErrorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      finishOrderStatus: null == finishOrderStatus
          ? _value.finishOrderStatus
          : finishOrderStatus // ignore: cast_nullable_to_non_nullable
              as FinishOrderStatus,
      finishOrderMessage: freezed == finishOrderMessage
          ? _value.finishOrderMessage
          : finishOrderMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      acceptOrderResponse: freezed == acceptOrderResponse
          ? _value.acceptOrderResponse
          : acceptOrderResponse // ignore: cast_nullable_to_non_nullable
              as VendorAcceptOrderResponseModel?,
    ));
  }
}

/// @nodoc

class _$HomeDataStateImpl implements _HomeDataState {
  const _$HomeDataStateImpl(
      {this.status = HomeDataStatus.initial,
      this.orderCountsStatus = OrderCount.initial,
      this.acceptOrder = AcceptOrder.initial,
      final List<VendorOrderNotificationModel> vendorNotifications = const [],
      this.vendorMyOrdersStatus = VendorMyOrdersStatus.initial,
      final List<VendorOrderListResponse> vendorMyOrders = const [],
      this.orderCountData,
      this.errorMessageOrder,
      this.deliveryPartnerStatus = DeliveryPartnerStatus.initial,
      final List<DeliveryPartnerModel> deliveryPartners = const [],
      this.deliveryPartnerErrorMessage,
      this.finishOrderStatus = FinishOrderStatus.initial,
      this.finishOrderMessage,
      this.errorMessage,
      this.acceptOrderResponse})
      : _vendorNotifications = vendorNotifications,
        _vendorMyOrders = vendorMyOrders,
        _deliveryPartners = deliveryPartners;

  @override
  @JsonKey()
  final HomeDataStatus status;
  @override
  @JsonKey()
  final OrderCount orderCountsStatus;
  @override
  @JsonKey()
  final AcceptOrder acceptOrder;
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
  @JsonKey()
  final VendorMyOrdersStatus vendorMyOrdersStatus;
  final List<VendorOrderListResponse> _vendorMyOrders;
  @override
  @JsonKey()
  List<VendorOrderListResponse> get vendorMyOrders {
    if (_vendorMyOrders is EqualUnmodifiableListView) return _vendorMyOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_vendorMyOrders);
  }

  @override
  final OrderCounts? orderCountData;
  @override
  final String? errorMessageOrder;
// 👇 Delivery Partner Section
  @override
  @JsonKey()
  final DeliveryPartnerStatus deliveryPartnerStatus;
  final List<DeliveryPartnerModel> _deliveryPartners;
  @override
  @JsonKey()
  List<DeliveryPartnerModel> get deliveryPartners {
    if (_deliveryPartners is EqualUnmodifiableListView)
      return _deliveryPartners;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_deliveryPartners);
  }

// ✅ safer than nullable
  @override
  final String? deliveryPartnerErrorMessage;
  @override
  @JsonKey()
  final FinishOrderStatus finishOrderStatus;
  @override
  final String? finishOrderMessage;
  @override
  final String? errorMessage;
  @override
  final VendorAcceptOrderResponseModel? acceptOrderResponse;

  @override
  String toString() {
    return 'HomeDataState(status: $status, orderCountsStatus: $orderCountsStatus, acceptOrder: $acceptOrder, vendorNotifications: $vendorNotifications, vendorMyOrdersStatus: $vendorMyOrdersStatus, vendorMyOrders: $vendorMyOrders, orderCountData: $orderCountData, errorMessageOrder: $errorMessageOrder, deliveryPartnerStatus: $deliveryPartnerStatus, deliveryPartners: $deliveryPartners, deliveryPartnerErrorMessage: $deliveryPartnerErrorMessage, finishOrderStatus: $finishOrderStatus, finishOrderMessage: $finishOrderMessage, errorMessage: $errorMessage, acceptOrderResponse: $acceptOrderResponse)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeDataStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.orderCountsStatus, orderCountsStatus) ||
                other.orderCountsStatus == orderCountsStatus) &&
            (identical(other.acceptOrder, acceptOrder) ||
                other.acceptOrder == acceptOrder) &&
            const DeepCollectionEquality()
                .equals(other._vendorNotifications, _vendorNotifications) &&
            (identical(other.vendorMyOrdersStatus, vendorMyOrdersStatus) ||
                other.vendorMyOrdersStatus == vendorMyOrdersStatus) &&
            const DeepCollectionEquality()
                .equals(other._vendorMyOrders, _vendorMyOrders) &&
            (identical(other.orderCountData, orderCountData) ||
                other.orderCountData == orderCountData) &&
            (identical(other.errorMessageOrder, errorMessageOrder) ||
                other.errorMessageOrder == errorMessageOrder) &&
            (identical(other.deliveryPartnerStatus, deliveryPartnerStatus) ||
                other.deliveryPartnerStatus == deliveryPartnerStatus) &&
            const DeepCollectionEquality()
                .equals(other._deliveryPartners, _deliveryPartners) &&
            (identical(other.deliveryPartnerErrorMessage,
                    deliveryPartnerErrorMessage) ||
                other.deliveryPartnerErrorMessage ==
                    deliveryPartnerErrorMessage) &&
            (identical(other.finishOrderStatus, finishOrderStatus) ||
                other.finishOrderStatus == finishOrderStatus) &&
            (identical(other.finishOrderMessage, finishOrderMessage) ||
                other.finishOrderMessage == finishOrderMessage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.acceptOrderResponse, acceptOrderResponse) ||
                other.acceptOrderResponse == acceptOrderResponse));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      orderCountsStatus,
      acceptOrder,
      const DeepCollectionEquality().hash(_vendorNotifications),
      vendorMyOrdersStatus,
      const DeepCollectionEquality().hash(_vendorMyOrders),
      orderCountData,
      errorMessageOrder,
      deliveryPartnerStatus,
      const DeepCollectionEquality().hash(_deliveryPartners),
      deliveryPartnerErrorMessage,
      finishOrderStatus,
      finishOrderMessage,
      errorMessage,
      acceptOrderResponse);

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
          final OrderCount orderCountsStatus,
          final AcceptOrder acceptOrder,
          final List<VendorOrderNotificationModel> vendorNotifications,
          final VendorMyOrdersStatus vendorMyOrdersStatus,
          final List<VendorOrderListResponse> vendorMyOrders,
          final OrderCounts? orderCountData,
          final String? errorMessageOrder,
          final DeliveryPartnerStatus deliveryPartnerStatus,
          final List<DeliveryPartnerModel> deliveryPartners,
          final String? deliveryPartnerErrorMessage,
          final FinishOrderStatus finishOrderStatus,
          final String? finishOrderMessage,
          final String? errorMessage,
          final VendorAcceptOrderResponseModel? acceptOrderResponse}) =
      _$HomeDataStateImpl;

  @override
  HomeDataStatus get status;
  @override
  OrderCount get orderCountsStatus;
  @override
  AcceptOrder get acceptOrder;
  @override
  List<VendorOrderNotificationModel> get vendorNotifications;
  @override
  VendorMyOrdersStatus get vendorMyOrdersStatus;
  @override
  List<VendorOrderListResponse> get vendorMyOrders;
  @override
  OrderCounts? get orderCountData;
  @override
  String? get errorMessageOrder; // 👇 Delivery Partner Section
  @override
  DeliveryPartnerStatus get deliveryPartnerStatus;
  @override
  List<DeliveryPartnerModel> get deliveryPartners; // ✅ safer than nullable
  @override
  String? get deliveryPartnerErrorMessage;
  @override
  FinishOrderStatus get finishOrderStatus;
  @override
  String? get finishOrderMessage;
  @override
  String? get errorMessage;
  @override
  VendorAcceptOrderResponseModel? get acceptOrderResponse;

  /// Create a copy of HomeDataState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeDataStateImplCopyWith<_$HomeDataStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
