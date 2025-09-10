part of 'rest_history_bloc.dart';

@freezed
class RestHistoryEvent with _$RestHistoryEvent {
  const factory RestHistoryEvent.loadMaidHistoryData() = LoadMaidHistoryData;
  const factory RestHistoryEvent.searchMaidOrders({
    required String query,
  }) = SearchMaidOrders;
  const factory RestHistoryEvent.changeMaidTabIndex({
    required int index,
  }) = ChangeMaidTabIndex;
}
