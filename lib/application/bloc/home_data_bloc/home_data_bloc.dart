import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/order_counts.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_accept_reject_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_response.dart';
import '../../../domain/facade/i_homedata_facade.dart';
import '../../../domain/models/vendor_order_notification_model.dart';

part 'home_data_event.dart';
part 'home_data_state.dart';
part 'home_data_bloc.freezed.dart';

@injectable
class HomeDataBloc extends Bloc<HomeDataEvent, HomeDataState> {
  final IHomedataFacade _homedataFacade;

  HomeDataBloc(this._homedataFacade) : super(const HomeDataState()) {
    on<GetVendorNotifications>(_onGetVendorNotifications);
    on<GetOrderCounts>(_onGetOrderCounts);
    on<VendorAcceptOrRejectOrder>(_onVendorAcceptOrRejectOrder);
    on<GetVendorMyOrders>(_onGetVendorMyOrders);
  }

  Future<void> _onGetOrderCounts(
    GetOrderCounts event,
    Emitter<HomeDataState> emit,
  ) async {
    emit(state.copyWith(orderCountsStatus: OrderCount.loading));

    final result = await _homedataFacade.getOrderCounts(
      serviceCode: event.serviceCode,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        orderCountsStatus: OrderCount.error,
        errorMessage: failure.errorMsg,
        
      )),
      (response) => emit(state.copyWith(
        orderCountsStatus: OrderCount.success,
        orderCountData: response,
      )),
    );
  }

  Future<void> _onGetVendorNotifications(
    GetVendorNotifications event,
    Emitter<HomeDataState> emit,
  ) async {
    emit(state.copyWith(status: HomeDataStatus.loading));

    final result = await _homedataFacade.getVendorOrderNotifications(
      serviceCode: event.serviceCode,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeDataStatus.error,
        errorMessage: failure.errorMsg,
      )),
      (response) => emit(state.copyWith(
        status: HomeDataStatus.success,
        vendorNotifications: response.data ?? [],
      )),
    );
  }
  Future<void> _onVendorAcceptOrRejectOrder(
  VendorAcceptOrRejectOrder event,
  Emitter<HomeDataState> emit,
) async {
  emit(state.copyWith(acceptOrder: AcceptOrder.loading));

  final result = await _homedataFacade.vendorAcceptOrRejectOrder(
    orderNotificationId: event.orderNotificationId,
    orderId: event.orderId,
    action: event.action,
  );

  result.fold(
    (failure) => emit(state.copyWith(
      acceptOrder: AcceptOrder.error,
      errorMessage: failure.errorMsg,
    )),
    (response) => emit(state.copyWith(
      acceptOrder: AcceptOrder.success,
      acceptOrderResponse: response,
    )),
  );
}

Future<void> _onGetVendorMyOrders(
  GetVendorMyOrders event,
  Emitter<HomeDataState> emit,
) async {
  emit(state.copyWith(vendorMyOrdersStatus: VendorMyOrdersStatus.loading));

  final result = await _homedataFacade.getVendorMyOrders(status: event.status);

  result.fold(
    (failure) => emit(state.copyWith(
      vendorMyOrdersStatus: VendorMyOrdersStatus.error,
    
    )),
    (response) => emit(state.copyWith(
      vendorMyOrdersStatus: VendorMyOrdersStatus.success,
      vendorMyOrders: response,
    )),
  );
}
}
