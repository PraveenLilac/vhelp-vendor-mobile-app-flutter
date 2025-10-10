part of 'authentication_bloc.dart';

@freezed
class AuthenticationState with _$AuthenticationState {
  const factory AuthenticationState({
    required bool loading,
    required AutovalidateMode autovalidateMode,
    required String otpValue,
    required String? otpErrorText,
    required int countdownSeconds,
    required String email,
    required String password,
    required String phone,
    required Option<Either<MainFailure, LoginResponseModel>> loginResult,
    required bool otpRequested,
    String? errorMessage,
    List<Map<String, dynamic>>? services,
    required Option<Either<MainFailure, VendorRegistrationResponseModel>> vendorRegistrationResult,
  }) = _AuthenticationState;
  factory AuthenticationState.initial() => AuthenticationState(
        loading: false,
        autovalidateMode: AutovalidateMode.disabled,
        otpValue: '',
        otpErrorText: null,
        countdownSeconds: 0,
        email: '',
        password: '',
        loginResult: none(),
        otpRequested: false,
        errorMessage: null,
        services: null,
        phone: '',
        vendorRegistrationResult: none(),
      );
}
