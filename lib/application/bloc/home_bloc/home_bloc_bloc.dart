import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/rest_order_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/repositories/i_profile_repository.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';

part 'home_bloc_event.dart';
part 'home_bloc_state.dart';
part 'home_bloc_bloc.freezed.dart';

class HomeBlocBloc extends Bloc<HomeBlocEvent, HomeBlocState> {
  final IVendorRepository _vendorRepository = sl<IVendorRepository>();

  HomeBlocBloc() : super(HomeBlocState.initial()) {
    on<LoadHomeData>(_onLoadData);
    on<ChangeTabIndex>(_onChangeTabIndex);
    on<UpdateReasonIndex>(_updateReasonIndex);
    on<ChangeVendorStatus>(_onChangeVendorStatus);
  }

  Future<void> _onLoadData(
      LoadHomeData event, Emitter<HomeBlocState> emit) async {
    emit(state.copyWith(loading: true));

    // Fetch vendor details when home loads
    await _vendorRepository.getLoggedVendorDetails();

    emit(state.copyWith(
      loading: false,
      vendorActive: state.vendorActive,
      notifications: ["New Order #1", "New Order #2"],
      pendingOrders: [
        MyOrdersModel(status: "pending", description: "Pending Order #1"),
      ],
      progressOrders: [
        MyOrdersModel(status: "progress", description: "Progress Order #1"),
      ],
      completedOrders: [
        MyOrdersModel(status: "completed", description: "Completed Order #1"),
      ],
    ));
  }

  void _onChangeTabIndex(ChangeTabIndex event, Emitter<HomeBlocState> emit) {
    emit(state.copyWith(tabIndex: event.index));
  }

  void _updateReasonIndex(
      UpdateReasonIndex event, Emitter<HomeBlocState> emit) {
    emit(state.copyWith(reason: event.index));
  }

  Future<void> _onChangeVendorStatus(
      ChangeVendorStatus event, Emitter<HomeBlocState> emit) async {
    emit(state.copyWith(loading: true));
    final res = await _vendorRepository.changeVendorStatus(
      status: event.status,
      serviceCode: 'home-service',
    );
    res.fold((l) {
      emit(state.copyWith(loading: false));
    }, (r) {
      emit(state.copyWith(loading: false, vendorActive: event.status == 1));
    });
  }
}
