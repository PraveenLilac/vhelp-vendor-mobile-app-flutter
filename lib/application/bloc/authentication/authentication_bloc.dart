import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../../domain/core/di/injection.dart';
import '../../../domain/core/failures/failures.dart';
import '../../../domain/models/login_request_model.dart';
import '../../../domain/models/user_model.dart';
import '../../../domain/models/vendor_registration_request_model.dart';
import '../../../domain/models/vendor_registration_response_model.dart';
import '../../../domain/facade/i_authentication_facade.dart';
import '../../../domain/facade/i_profile_facade.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';
part 'authentication_bloc.freezed.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  Timer? _resendOtpTimer;
  final IAuthenticationRepository _authenticationRepository;
  final IVendorRepository _vendorRepository = sl<IVendorRepository>();

  AuthenticationBloc(this._authenticationRepository)
      : super(AuthenticationState.initial()) {
    on<Circle>(_loader);
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
    on<EmailLoginPressed>(_onEmailLoginPressed);
    on<OtpChanged>(_onOtpChanged);
    on<ResendOtp>(_onResendOtp);
    on<_UpdateCountdown>(_onUpdateCountdown);
    on<GenerateOtp>(_onGenerateOtp);
    on<VerifyOtp>(_onVerifyOtp);
    on<ClearOtpRequested>(
        (event, emit) => emit(state.copyWith(otpRequested: false)));
    on<GetAllServiceRequested>(_onGetAllServiceRequested);
    on<RegisterVendor>(_onRegisterVendor);
  }
  void _loader(
    AuthenticationEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(state.copyWith(loading: true));
    await Future.delayed(Duration(seconds: 2));
    emit(state.copyWith(loading: false));
  }

  Future<void> _onGetAllServiceRequested(
      GetAllServiceRequested event, Emitter<AuthenticationState> emit) async {
    emit(state.copyWith(loading: true));
    final res = await _authenticationRepository.getAllService();
    res.fold(
      (l) => emit(state.copyWith(loading: false, errorMessage: l.errorMsg)),
      (list) => emit(state.copyWith(loading: false, services: list)),
    );
  }

  Future<void> _onRegisterVendor(
      RegisterVendor event, Emitter<AuthenticationState> emit) async {
    emit(state.copyWith(loading: true));
    
    final request = VendorRegistrationRequestModel(
      vendorName: event.vendorName,
      serviceId: event.serviceId,
      categoryId: event.categoryId,
      ownerName: event.ownerName,
      regMobileNo: event.regMobileNo,
      email: event.email,
      altNo: event.altNo,
      cityId: event.cityId,
      areaId: event.areaId,
      latitude: event.latitude,
      longitude: event.longitude,
      logo: event.logo,
    );

    final result = await _authenticationRepository.registerVendor(request);
    
    emit(state.copyWith(
      loading: false,
      vendorRegistrationResult: some(result),
    ));

    result.fold(
      (failure) {
        emit(state.copyWith(
          errorMessage: failure.errorMsg,
          vendorRegistrationResult: none(),
        ));
      },
      (response) {
        if (response.isSuccess) {
          emit(state.copyWith(
            errorMessage: null,
            vendorRegistrationResult: none(),
          ));
        } else {
          emit(state.copyWith(
            errorMessage: response.errormessage,
            vendorRegistrationResult: none(),
          ));
        }
      },
    );
  }

  void _onEmailChanged(EmailChanged event, Emitter<AuthenticationState> emit) {
    emit(state.copyWith(email: event.value));
  }

  void _onPasswordChanged(
      PasswordChanged event, Emitter<AuthenticationState> emit) {
    emit(state.copyWith(password: event.value));
  }

  Future<void> _onEmailLoginPressed(
    EmailLoginPressed event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(state.copyWith(
        loading: true, autovalidateMode: AutovalidateMode.always));

    if (state.email.isEmpty || state.password.isEmpty) {
      emit(state.copyWith(loading: false));
      return;
    }

    final loginRequest = LoginRequestModel(
      email: state.email,
      password: state.password,
      userType: 'vendor',
    );

    final result = await _authenticationRepository.emailLogin(loginRequest);

    emit(state.copyWith(
      loading: false,
      loginResult: some(result),
    ));

    result.fold(
      (failure) {
        // Handle login failure
        emit(state.copyWith(loginResult: none()));
      },
      (loginResponse) async {
        // Handle successful login
        final prefs = sl<SharedPreferences>();
        await prefs.setString('token', loginResponse.data.token);
        await prefs.setInt('vendor_id', loginResponse.data.id);
        await prefs.setString('user_id', loginResponse.data.id.toString());
        await prefs.setString('user_email', loginResponse.data.email);
        await prefs.setString('user_name', loginResponse.data.name ?? '');
        await prefs.setString('user_mobile', loginResponse.data.mobile);
        await prefs.setString('user_type', loginResponse.data.type ?? 'vendor');
        

        // Fetch and store logged vendor details immediately after login
        final vendorRes = await _vendorRepository.getLoggedVendorDetails();
        vendorRes.fold((l) {}, (r) async {
          await prefs.setString(
              'logged_vendor_details', jsonEncode(r.data?.toJson()));
        });

        emit(state.copyWith(loginResult: none()));
      },
    );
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

  Future<void> _onGenerateOtp(
      GenerateOtp event, Emitter<AuthenticationState> emit) async {
    emit(state.copyWith(loading: true));
    final res = await _authenticationRepository.generateUserOtp(
        mobileNumber: event.mobile, userType: 'vendor');
    res.fold(
      (l) => emit(state.copyWith(
          loading: false, otpRequested: false, errorMessage: l.errorMsg)),
      (r) => emit(state.copyWith(
          phone: event.mobile,
          loading: false,
          otpRequested: true,
          errorMessage: null)),
    );
  }

  Future<void> _onVerifyOtp(
      VerifyOtp event, Emitter<AuthenticationState> emit) async {
    emit(state.copyWith(loading: true));
    final res = await _authenticationRepository.verifyUserOtp(
        mobileNumber: event.mobile, otp: event.otp);
    emit(state.copyWith(loading: false, loginResult: some(res)));
    res.fold(
      (failure) => emit(state.copyWith(loginResult: none())),
      (loginResponse) async {
        final prefs = sl<SharedPreferences>();
        await prefs.setString('token', loginResponse.data.token);
        await prefs.setInt('vendor_id', loginResponse.data.id);
        await prefs.setString('user_id', loginResponse.data.id.toString());
        await prefs.setString('user_email', loginResponse.data.email ?? '');
        await prefs.setString('user_name', loginResponse.data.name ?? '');
        await prefs.setString('user_mobile', loginResponse.data.mobile);
        await prefs.setString('user_type', loginResponse.data.type ?? 'vendor');

        final vendorRes = await _vendorRepository.getLoggedVendorDetails();
        vendorRes.fold((l) {}, (r) async {
          await prefs.setString(
              'logged_vendor_details', jsonEncode(r.data?.toJson()));
        });

        emit(state.copyWith(loginResult: none()));
      },
    );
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
