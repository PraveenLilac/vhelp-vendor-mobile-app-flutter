part of 'rest_history_bloc.dart';

@freezed
class RestHistoryState with _$RestHistoryState {
  const factory RestHistoryState({
    @Default(false) bool loading,
    @Default(0) int tabIndex,
    @Default('') String searchQuery,
    @Default([]) List<MaidOrderModel> completedOrders,
    @Default([]) List<MaidOrderModel> cancelledOrders,
    @Default([]) List<MaidOrderModel> filteredCompletedOrders,
    @Default([]) List<MaidOrderModel> filteredCancelledOrders,
    String? errorMessage,
  }) = _RestHistoryState;

  factory RestHistoryState.initial() => const RestHistoryState();
}
