import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meta/meta.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';
part 'authentication_bloc.freezed.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  Timer? _resendOtpTimer;

  AuthenticationBloc() : super(AuthenticationState.initial()) {
    on<Circle>(_loader);
    on<OtpChanged>(_onOtpChanged);
    on<ResendOtp>(_onResendOtp);
    on<_UpdateCountdown>(_onUpdateCountdown);
  }
  void _loader(
    AuthenticationEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(state.copyWith(loading: true));
    await Future.delayed(Duration(seconds: 2));
    emit(state.copyWith(loading: false));
  }

  void _onOtpChanged(OtpChanged event, Emitter<AuthenticationState> emit) {
    emit(state.copyWith(otpValue: event.value));
  }

  Future<void> _onResendOtp(
      ResendOtp event, Emitter<AuthenticationState> emit) async {
    _resendOtpTimer?.cancel();
    emit(state.copyWith(countdownSeconds: 30));

    _resendOtpTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (state.countdownSeconds > 0) {
        add(_UpdateCountdown(state.countdownSeconds - 1));
      } else {
        timer.cancel();
      }
    });
  }

  void _onUpdateCountdown(
      _UpdateCountdown event, Emitter<AuthenticationState> emit) {
    emit(state.copyWith(countdownSeconds: event.value));
  }

  @override
  Future<void> close() {
    _resendOtpTimer?.cancel();
    return super.close();
  }

  String? pinValidation(String? value) {
    return value!.isEmpty
        ? "OTP is required"
        : value.length < 4
            ? "Please enter a valid otp"
            : null;
  }
}
