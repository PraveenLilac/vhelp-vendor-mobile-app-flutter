import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
class MainFailure with _$MainFailure {
  const factory MainFailure.serverFailure({
    required String errorMsg,
  }) = ServerFailure;
  const factory MainFailure.alredyExists({
    required String errorMsg,
  }) = _AlredyExist;
  const factory MainFailure.dataNotFount({
    required String errorMsg,
  }) = DataNotFount;

  const factory MainFailure.invalidPhoneNumber({
    required String errorMsg,
  }) = _InvalidPhoneNumber;

  const factory MainFailure.pickFailed({
    required String errorMsg,
  }) = _PickFailed;

  const factory MainFailure.authenticationFailure({
    required String errorMsg,
  }) = AuthenticationFailure;

  const factory MainFailure.userNotFount({
    required String errorMsg,
  }) = UserNotFount;

  const factory MainFailure.videoPlayerFailure({
    required String errorMsg,
  }) = VideoPlayerFailure;

  const factory MainFailure.getWatermarkFailure({
    required String errorMsg,
  }) = GetWatermarkFailure;

  const factory MainFailure.customError({
    required String errorMsg,
  }) = CustomError;

  const factory MainFailure.genericError({
    required String errorMsg,
  }) = GenericError;
}
