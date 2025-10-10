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
  const factory AuthenticationEvent.generateOtp({required String mobile}) =
      GenerateOtp;
  const factory AuthenticationEvent.verifyOtp({
    required String mobile,
    required String otp,
  }) = VerifyOtp;
  const factory AuthenticationEvent.clearOtpRequested() = ClearOtpRequested;
  const factory AuthenticationEvent.getAllServiceRequested() =
      GetAllServiceRequested;
  const factory AuthenticationEvent.registerVendor({
    required String vendorName,
    required int serviceId,
    int? categoryId,
    required String ownerName,
    required String regMobileNo,
    required String email,
    String? altNo,
    required int cityId,
    required int areaId,
    required double latitude,
    required double longitude,
    File? logo,
  }) = RegisterVendor;
}
