import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/history/history_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_homedata_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_response.dart';

part 'rest_history_event.dart';
part 'rest_history_state.dart';
part 'rest_history_bloc.freezed.dart';

class RestHistoryBloc extends Bloc<RestHistoryEvent, RestHistoryState> {
  RestHistoryBloc() : super(RestHistoryState.initial()) {
    on<LoadMaidHistoryData>(_onLoadData);
    on<SearchMaidOrders>(_onSearchOrders);
    on<ChangeMaidTabIndex>(_onChangeTabIndex);
  }

  Future<void> _onLoadData(
    LoadMaidHistoryData event,
    Emitter<RestHistoryState> emit,
  ) async {
    emit(state.copyWith(loading: true, errorMessage: null));

    final facade = sl<IHomedataFacade>();

    // Fetch completed and cancelled initially
    final completedRes = await facade.getVendorMyOrders(status: 'completed');
    final cancelledRes = await facade.getVendorMyOrders(status: 'cancelled');

    completedRes.fold((failure) {
      emit(state.copyWith(
        loading: false,
        errorMessage: failure.errorMsg,
      ));
    }, (completedList) {
      cancelledRes.fold((failure) {
        emit(state.copyWith(
          loading: false,
          errorMessage: failure.errorMsg,
        ));
      }, (cancelledList) {
        final completedMapped = _mapVendorOrdersToMaid(completedList);
        final cancelledMapped = _mapVendorOrdersToMaid(cancelledList);

        emit(state.copyWith(
          loading: false,
          completedOrders: completedMapped,
          cancelledOrders: cancelledMapped,
          filteredCompletedOrders: completedMapped,
          filteredCancelledOrders: cancelledMapped,
          tabIndex: 0,
          searchQuery: '',
          errorMessage: null,
        ));
      });
    });
  }

  void _onSearchOrders(
    SearchMaidOrders event,
    Emitter<RestHistoryState> emit,
  ) {
    List<MaidOrderModel> newFilteredCompleted = state.completedOrders;
    List<MaidOrderModel> newFilteredCancelled = state.cancelledOrders;

    if (event.query.isNotEmpty) {
      newFilteredCompleted = state.completedOrders.where((order) {
        return order.orderNumber
                .toLowerCase()
                .contains(event.query.toLowerCase()) ||
            order.customerName
                .toLowerCase()
                .contains(event.query.toLowerCase());
      }).toList();

      newFilteredCancelled = state.cancelledOrders.where((order) {
        return order.orderNumber
                .toLowerCase()
                .contains(event.query.toLowerCase()) ||
            order.customerName
                .toLowerCase()
                .contains(event.query.toLowerCase());
      }).toList();
    }

    emit(state.copyWith(
      filteredCompletedOrders: newFilteredCompleted,
      filteredCancelledOrders: newFilteredCancelled,
      searchQuery: event.query,
    ));
  }

  void _onChangeTabIndex(
    ChangeMaidTabIndex event,
    Emitter<RestHistoryState> emit,
  ) {
    emit(state.copyWith(tabIndex: event.index));
  }

  List<MaidOrderModel> _mapVendorOrdersToMaid(
      List<VendorOrderListResponse> list) {
    return list.map((o) {
      final orderable = o.orderable;
      return MaidOrderModel(
        id: (o.id ?? 0).toString(),
        orderNumber: o.orderNumber ?? '-',
        customerName: orderable?.user?.name ?? '-',
        address: orderable?.shippingAddress ?? '-',
        totalAmount: double.tryParse(orderable?.orderTotal ?? '0') ?? 0,
        status: (orderable?.status ?? '').toLowerCase(),
        orderDate: orderable?.orderDate ?? o.createdAt ?? DateTime.now(),
      );
    }).toList();
  }
}
