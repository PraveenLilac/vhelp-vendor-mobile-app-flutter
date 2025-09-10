import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/history/history_model.dart';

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
    emit(state.copyWith(loading: true));

    await Future.delayed(const Duration(seconds: 1)); // Simulate API delay

    emit(state.copyWith(
      loading: false,
      completedOrders: DummyMaidOrderData.completedOrders,
      cancelledOrders: DummyMaidOrderData.cancelledOrders,
      filteredCompletedOrders: DummyMaidOrderData.completedOrders,
      filteredCancelledOrders: DummyMaidOrderData.cancelledOrders,
      tabIndex: 0,
      searchQuery: '',
    ));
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
}
