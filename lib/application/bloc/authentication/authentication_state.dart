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
    required Option<Either<MainFailure, LoginResponseModel>> loginResult,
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
      );
}
