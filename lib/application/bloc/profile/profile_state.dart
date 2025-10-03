part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    required bool loading,
    required List<VendorReview> reviews,
    String? failureMessage,
    required bool notificationsLoading,
    String? notificationsFailure,
    required Map<String, List<AppNotification>> notificationsGrouped,
    LoggedVendorDetails? loggedVendorDetails,
    required List<VendorTransactionItem> transactions,
  }) = _ProfileState;

  factory ProfileState.initial() => const ProfileState(
        loading: false,
        reviews: [],
        failureMessage: null,
        notificationsLoading: false,
        notificationsFailure: null,
        notificationsGrouped: {},
        loggedVendorDetails: null,
        transactions: [],
      );
}
