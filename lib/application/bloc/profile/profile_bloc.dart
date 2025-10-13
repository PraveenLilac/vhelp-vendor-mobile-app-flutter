import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/app_details.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/notification_models.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/review_models.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_profile_facade.dart';
import 'dart:convert';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_details.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/transaction_report.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final IProfileRepository _profileRepository;
  final INotificationRepository _notificationRepository;
  final IVendorRepository _vendorRepository = sl<IVendorRepository>();

  ProfileBloc(this._profileRepository, this._notificationRepository)
      : super(ProfileState.initial()) {
    on<FetchVendorReviews>(_onFetchVendorReviews);
    on<FetchNotifications>(_onFetchNotifications);
    on<FetchLoggedVendorDetails>(_onFetchLoggedVendorDetails);
    on<FetchVendorTransactionReport>(_onFetchVendorTransactionReport);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onFetchVendorReviews(
      FetchVendorReviews event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(loading: true));

    final prefs = sl<SharedPreferences>();
    final raw = prefs.getString('logged_vendor_details');
    int? vendorId;
    if (raw != null) {
      try {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        vendorId = map['id'] as int?;
      } catch (_) {}
    }
    vendorId ??= prefs.getInt('vendor_id');
    if (vendorId == null) {
      emit(state.copyWith(
        loading: false,
        failureMessage: 'Vendor not found',
      ));
      return;
    }

    final result = await _profileRepository.getVendorReviews(
      vendorId: event.id,
      serviceCode: event.serviceCode,
    );

    result.fold(
      (l) => emit(state.copyWith(
        loading: false,
        failureMessage: l.errorMsg,
      )),
      (r) => emit(state.copyWith(
        loading: false,
        reviews: r.data,
      )),
    );
  }

  Future<void> _onFetchNotifications(
      FetchNotifications event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(notificationsLoading: true));
    final res = await _notificationRepository.getNotifications();
    res.fold(
      (l) => emit(state.copyWith(
        notificationsLoading: false,
        notificationsFailure: l.errorMsg,
      )),
      (r) => emit(state.copyWith(
        notificationsLoading: false,
        notificationsGrouped: r.data,
      )),
    );
  }

  Future<void> _onFetchLoggedVendorDetails(
    FetchLoggedVendorDetails event,
    Emitter<ProfileState> emit,
  ) async {
    print("📌 [_onFetchLoggedVendorDetails] Event triggered");

    final res = await _vendorRepository.getLoggedVendorDetails();

    res.fold(
      (l) {
        print("❌ Failed to fetch vendor details: ${l.errorMsg}");
        emit(state.copyWith(failureMessage: l.errorMsg));
      },
      (r) {
        print("✅ Vendor details fetched: ${r.data}");

        emit(state.copyWith(loggedVendorDetails: r.data));
        AppDetails.globalNavigatorKey.currentContext!
            .read<HomeBlocBloc>()
            .add(ChangeVendorStatus(r.data?.status ?? 0));
        AppDetails.globalNavigatorKey.currentContext!
            .read<HomeDataBloc>()
            .add(GetVendorNotifications(
              serviceCode: r.data?.service?.slug ?? '',
            ));
        AppDetails.globalNavigatorKey.currentContext!
            .read<HomeDataBloc>()
            .add(GetOrderCounts(
              serviceCode: r.data?.service?.slug ?? '',
            ));
      },
    );
  }

  Future<void> _onFetchVendorTransactionReport(
    FetchVendorTransactionReport event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(loading: true));

    final now = DateTime.now();
    final end = now;
    final start = DateTime(now.year - 2, now.month, now.day);
    String fmt(DateTime d) =>
        "${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

    final res = await _vendorRepository.getVendorTransactionReport(
      startDate: fmt(start),
      endDate: fmt(end),
      serviceCode: 'resto',
    );

    res.fold(
      (l) => emit(state.copyWith(loading: false, failureMessage: l.errorMsg)),
      (r) => emit(state.copyWith(loading: false, transactions: r.data)),
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<ProfileState> emit,
  ) async {
    final res = await _vendorRepository.logout(deviceId: event.deviceId);
    res.fold(
      (l) => emit(state.copyWith(failureMessage: l.errorMsg)),
      (r) async {
        final prefs = sl<SharedPreferences>();
        await prefs.clear();
      },
    );
  }
}
