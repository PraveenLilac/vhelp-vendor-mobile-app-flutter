part of 'home_data_bloc.dart';

@freezed
class HomeDataState with _$HomeDataState {
  const factory HomeDataState({
    @Default(HomeDataStatus.initial) HomeDataStatus status,
    @Default([]) List<VendorOrderNotificationModel> vendorNotifications,
    String? errorMessage,
  }) = _HomeDataState;
}
