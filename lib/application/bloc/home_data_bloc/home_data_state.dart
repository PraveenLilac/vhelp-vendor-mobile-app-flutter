part of 'home_data_bloc.dart';

@freezed
class HomeDataState with _$HomeDataState {
  const factory HomeDataState({
    @Default(HomeDataStatus.initial) HomeDataStatus status,
    @Default(OrderCount.initial) OrderCount orderCountsStatus,
    @Default(AcceptOrder.initial) AcceptOrder acceptOrder,
    @Default([]) List<VendorOrderNotificationModel> vendorNotifications,
    @Default(VendorMyOrdersStatus.initial)
    VendorMyOrdersStatus vendorMyOrdersStatus,
    @Default([]) List<VendorOrderListResponse> vendorMyOrders,
    OrderCounts? orderCountData,
    String? errorMessageOrder,

    // 👇 Delivery Partner Section
    @Default(DeliveryPartnerStatus.initial)
    DeliveryPartnerStatus deliveryPartnerStatus,
    @Default([])
    List<DeliveryPartnerModel> deliveryPartners, // ✅ safer than nullable
    String? deliveryPartnerErrorMessage,
    @Default(FinishOrderStatus.initial) FinishOrderStatus finishOrderStatus,
    String? finishOrderMessage,
    String? errorMessage,
    VendorAcceptOrderResponseModel? acceptOrderResponse,
  }) = _HomeDataState;
}
