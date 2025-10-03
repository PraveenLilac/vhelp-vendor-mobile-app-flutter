part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.fetchVendorReviews(
      {required String serviceCode, required int id}) = FetchVendorReviews;
  const factory ProfileEvent.fetchNotifications() = FetchNotifications;
  const factory ProfileEvent.fetchLoggedVendorDetails() =
      FetchLoggedVendorDetails;
  const factory ProfileEvent.fetchVendorTransactionReport() =
      FetchVendorTransactionReport;
  const factory ProfileEvent.logout({required String deviceId}) =
      LogoutRequested;
}
