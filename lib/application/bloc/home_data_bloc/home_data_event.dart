part of 'home_data_bloc.dart';

@freezed
class HomeDataEvent with _$HomeDataEvent {
  const factory HomeDataEvent.started() = _Started;
  const factory HomeDataEvent.getVendorNotifications({
    
    required String serviceCode,
  }) = GetVendorNotifications;
    const factory HomeDataEvent.getOrderCounts({
    
    required String serviceCode,
  }) = GetOrderCounts;
    const factory HomeDataEvent.vendorAcceptOrRejectOrder({
  required String orderNotificationId,
  required String orderId,
  required String action,
}) = VendorAcceptOrRejectOrder;
 const factory HomeDataEvent.getVendorMyOrders({
    required String status,
  }) = GetVendorMyOrders;
   const factory HomeDataEvent.finishVendorOrder({
    required String orderNumber,
    required String workEndTime,
   
  }) = FinishVendorOrder;
  const factory HomeDataEvent.getDeliveryPartners() = GetDeliveryPartners;
  const factory HomeDataEvent.assignDeliveryPartner({
    required String orderNumber,
    required int deliveryPartnerId,
  }) = AssignDeliveryPartner;
}