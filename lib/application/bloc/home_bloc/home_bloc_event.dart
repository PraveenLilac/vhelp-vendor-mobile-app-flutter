part of 'home_bloc_bloc.dart';

@freezed
class HomeBlocEvent with _$HomeBlocEvent {
  const factory HomeBlocEvent.loadHomeData() = LoadHomeData;
  const factory HomeBlocEvent.updateReasonIndex(int index) = UpdateReasonIndex;
  const factory HomeBlocEvent.changeTabIndex(int index) = ChangeTabIndex;
  const factory HomeBlocEvent.started() = _Started;
  const factory HomeBlocEvent.changeVendorStatus(int status) =
      ChangeVendorStatus;
}
