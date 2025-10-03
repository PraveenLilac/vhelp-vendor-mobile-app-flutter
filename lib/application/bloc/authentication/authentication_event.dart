part of 'authentication_bloc.dart';

@freezed
class AuthenticationEvent with _$AuthenticationEvent {
  const factory AuthenticationEvent.emailChanged(String value) = EmailChanged;
  const factory AuthenticationEvent.passwordChanged(String value) =
      PasswordChanged;
  const factory AuthenticationEvent.emailLoginPressed() = EmailLoginPressed;
  const factory AuthenticationEvent.loader() = Circle;
  const factory AuthenticationEvent.otpChanged(String value) = OtpChanged;
  const factory AuthenticationEvent.resendOtp() = ResendOtp;
  const factory AuthenticationEvent.updateCountdown(int value) =
      _UpdateCountdown;
}
