import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import '../../../domain/facade/i_homedata_facade.dart';
import '../../../domain/models/vendor_order_notification_model.dart';

part 'home_data_event.dart';
part 'home_data_state.dart';
part 'home_data_bloc.freezed.dart';

@injectable
class HomeDataBloc extends Bloc<HomeDataEvent, HomeDataState> {
  final IHomedataFacade _homedataFacade;

  HomeDataBloc(this._homedataFacade) : super(const HomeDataState()) {
    on<GetVendorNotifications>(_onGetVendorNotifications);
  }

  Future<void> _onGetVendorNotifications(
    GetVendorNotifications event,
    Emitter<HomeDataState> emit,
  ) async {
    emit(state.copyWith(status: HomeDataStatus.loading));

    final result = await _homedataFacade.getVendorOrderNotifications(
      serviceCode: event.serviceCode,
    );

    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeDataStatus.error,
        errorMessage: failure.errorMsg,
      )),
      (response) => emit(state.copyWith(
        status: HomeDataStatus.success,
        vendorNotifications: response.data ?? [],
      )),
    );
  }
}
