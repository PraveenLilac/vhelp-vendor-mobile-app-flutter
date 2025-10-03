part of 'home_bloc_bloc.dart';

@freezed
class HomeBlocState with _$HomeBlocState {
  const factory HomeBlocState({
    required bool loading,
    required int tabIndex,
    required int reason,
    required bool vendorActive,
    required List<String> notifications,
    required List<MyOrdersModel> pendingOrders,
    required List<MyOrdersModel> progressOrders,
    required List<MyOrdersModel> completedOrders,
  }) = _HomeBlocState;

  factory HomeBlocState.initial() => HomeBlocState(
        loading: false,
        tabIndex: 0,
        vendorActive: false,
        notifications: [],
        pendingOrders: [],
        progressOrders: [],
        completedOrders: [],
        reason: 0,
      );
}
