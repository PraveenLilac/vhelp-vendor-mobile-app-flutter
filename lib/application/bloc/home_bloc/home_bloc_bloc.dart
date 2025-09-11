import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/rest_order_model.dart';

part 'home_bloc_event.dart';
part 'home_bloc_state.dart';
part 'home_bloc_bloc.freezed.dart';

class HomeBlocBloc extends Bloc<HomeBlocEvent, HomeBlocState> {
  HomeBlocBloc() : super(HomeBlocState.initial()) {
    on<LoadHomeData>(_onLoadData);
    on<ChangeTabIndex>(_onChangeTabIndex);
    on<UpdateReasonIndex>(_updateReasonIndex);
  }

  Future<void> _onLoadData(
      LoadHomeData event, Emitter<HomeBlocState> emit) async {
    emit(state.copyWith(loading: true));

    await Future.delayed(const Duration(seconds: 1)); // Simulate delay

    emit(state.copyWith(
      loading: false,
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
    void _updateReasonIndex(UpdateReasonIndex event, Emitter<HomeBlocState> emit) {
    emit(state.copyWith(reason: event.index));
  }
}
