// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authentication_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthenticationEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthenticationEventCopyWith<$Res> {
  factory $AuthenticationEventCopyWith(
          AuthenticationEvent value, $Res Function(AuthenticationEvent) then) =
      _$AuthenticationEventCopyWithImpl<$Res, AuthenticationEvent>;
}

/// @nodoc
class _$AuthenticationEventCopyWithImpl<$Res, $Val extends AuthenticationEvent>
    implements $AuthenticationEventCopyWith<$Res> {
  _$AuthenticationEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$EmailChangedImplCopyWith<$Res> {
  factory _$$EmailChangedImplCopyWith(
          _$EmailChangedImpl value, $Res Function(_$EmailChangedImpl) then) =
      __$$EmailChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String value});
}

/// @nodoc
class __$$EmailChangedImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$EmailChangedImpl>
    implements _$$EmailChangedImplCopyWith<$Res> {
  __$$EmailChangedImplCopyWithImpl(
      _$EmailChangedImpl _value, $Res Function(_$EmailChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$EmailChangedImpl(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$EmailChangedImpl implements EmailChanged {
  const _$EmailChangedImpl(this.value);

  @override
  final String value;

  @override
  String toString() {
    return 'AuthenticationEvent.emailChanged(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmailChangedImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmailChangedImplCopyWith<_$EmailChangedImpl> get copyWith =>
      __$$EmailChangedImplCopyWithImpl<_$EmailChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return emailChanged(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return emailChanged?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (emailChanged != null) {
      return emailChanged(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return emailChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return emailChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (emailChanged != null) {
      return emailChanged(this);
    }
    return orElse();
  }
}

abstract class EmailChanged implements AuthenticationEvent {
  const factory EmailChanged(final String value) = _$EmailChangedImpl;

  String get value;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmailChangedImplCopyWith<_$EmailChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PasswordChangedImplCopyWith<$Res> {
  factory _$$PasswordChangedImplCopyWith(_$PasswordChangedImpl value,
          $Res Function(_$PasswordChangedImpl) then) =
      __$$PasswordChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String value});
}

/// @nodoc
class __$$PasswordChangedImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$PasswordChangedImpl>
    implements _$$PasswordChangedImplCopyWith<$Res> {
  __$$PasswordChangedImplCopyWithImpl(
      _$PasswordChangedImpl _value, $Res Function(_$PasswordChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$PasswordChangedImpl(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$PasswordChangedImpl implements PasswordChanged {
  const _$PasswordChangedImpl(this.value);

  @override
  final String value;

  @override
  String toString() {
    return 'AuthenticationEvent.passwordChanged(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordChangedImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordChangedImplCopyWith<_$PasswordChangedImpl> get copyWith =>
      __$$PasswordChangedImplCopyWithImpl<_$PasswordChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return passwordChanged(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return passwordChanged?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (passwordChanged != null) {
      return passwordChanged(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return passwordChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return passwordChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (passwordChanged != null) {
      return passwordChanged(this);
    }
    return orElse();
  }
}

abstract class PasswordChanged implements AuthenticationEvent {
  const factory PasswordChanged(final String value) = _$PasswordChangedImpl;

  String get value;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PasswordChangedImplCopyWith<_$PasswordChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EmailLoginPressedImplCopyWith<$Res> {
  factory _$$EmailLoginPressedImplCopyWith(_$EmailLoginPressedImpl value,
          $Res Function(_$EmailLoginPressedImpl) then) =
      __$$EmailLoginPressedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$EmailLoginPressedImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$EmailLoginPressedImpl>
    implements _$$EmailLoginPressedImplCopyWith<$Res> {
  __$$EmailLoginPressedImplCopyWithImpl(_$EmailLoginPressedImpl _value,
      $Res Function(_$EmailLoginPressedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$EmailLoginPressedImpl implements EmailLoginPressed {
  const _$EmailLoginPressedImpl();

  @override
  String toString() {
    return 'AuthenticationEvent.emailLoginPressed()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$EmailLoginPressedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return emailLoginPressed();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return emailLoginPressed?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (emailLoginPressed != null) {
      return emailLoginPressed();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return emailLoginPressed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return emailLoginPressed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (emailLoginPressed != null) {
      return emailLoginPressed(this);
    }
    return orElse();
  }
}

abstract class EmailLoginPressed implements AuthenticationEvent {
  const factory EmailLoginPressed() = _$EmailLoginPressedImpl;
}

/// @nodoc
abstract class _$$CircleImplCopyWith<$Res> {
  factory _$$CircleImplCopyWith(
          _$CircleImpl value, $Res Function(_$CircleImpl) then) =
      __$$CircleImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$CircleImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$CircleImpl>
    implements _$$CircleImplCopyWith<$Res> {
  __$$CircleImplCopyWithImpl(
      _$CircleImpl _value, $Res Function(_$CircleImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$CircleImpl implements Circle {
  const _$CircleImpl();

  @override
  String toString() {
    return 'AuthenticationEvent.loader()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$CircleImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return loader();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return loader?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (loader != null) {
      return loader();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return loader(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return loader?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (loader != null) {
      return loader(this);
    }
    return orElse();
  }
}

abstract class Circle implements AuthenticationEvent {
  const factory Circle() = _$CircleImpl;
}

/// @nodoc
abstract class _$$OtpChangedImplCopyWith<$Res> {
  factory _$$OtpChangedImplCopyWith(
          _$OtpChangedImpl value, $Res Function(_$OtpChangedImpl) then) =
      __$$OtpChangedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String value});
}

/// @nodoc
class __$$OtpChangedImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$OtpChangedImpl>
    implements _$$OtpChangedImplCopyWith<$Res> {
  __$$OtpChangedImplCopyWithImpl(
      _$OtpChangedImpl _value, $Res Function(_$OtpChangedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$OtpChangedImpl(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$OtpChangedImpl implements OtpChanged {
  const _$OtpChangedImpl(this.value);

  @override
  final String value;

  @override
  String toString() {
    return 'AuthenticationEvent.otpChanged(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OtpChangedImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OtpChangedImplCopyWith<_$OtpChangedImpl> get copyWith =>
      __$$OtpChangedImplCopyWithImpl<_$OtpChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return otpChanged(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return otpChanged?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (otpChanged != null) {
      return otpChanged(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return otpChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return otpChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (otpChanged != null) {
      return otpChanged(this);
    }
    return orElse();
  }
}

abstract class OtpChanged implements AuthenticationEvent {
  const factory OtpChanged(final String value) = _$OtpChangedImpl;

  String get value;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OtpChangedImplCopyWith<_$OtpChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResendOtpImplCopyWith<$Res> {
  factory _$$ResendOtpImplCopyWith(
          _$ResendOtpImpl value, $Res Function(_$ResendOtpImpl) then) =
      __$$ResendOtpImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResendOtpImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$ResendOtpImpl>
    implements _$$ResendOtpImplCopyWith<$Res> {
  __$$ResendOtpImplCopyWithImpl(
      _$ResendOtpImpl _value, $Res Function(_$ResendOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResendOtpImpl implements ResendOtp {
  const _$ResendOtpImpl();

  @override
  String toString() {
    return 'AuthenticationEvent.resendOtp()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResendOtpImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return resendOtp();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return resendOtp?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (resendOtp != null) {
      return resendOtp();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return resendOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return resendOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (resendOtp != null) {
      return resendOtp(this);
    }
    return orElse();
  }
}

abstract class ResendOtp implements AuthenticationEvent {
  const factory ResendOtp() = _$ResendOtpImpl;
}

/// @nodoc
abstract class _$$UpdateCountdownImplCopyWith<$Res> {
  factory _$$UpdateCountdownImplCopyWith(_$UpdateCountdownImpl value,
          $Res Function(_$UpdateCountdownImpl) then) =
      __$$UpdateCountdownImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int value});
}

/// @nodoc
class __$$UpdateCountdownImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$UpdateCountdownImpl>
    implements _$$UpdateCountdownImplCopyWith<$Res> {
  __$$UpdateCountdownImplCopyWithImpl(
      _$UpdateCountdownImpl _value, $Res Function(_$UpdateCountdownImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
  }) {
    return _then(_$UpdateCountdownImpl(
      null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$UpdateCountdownImpl implements _UpdateCountdown {
  const _$UpdateCountdownImpl(this.value);

  @override
  final int value;

  @override
  String toString() {
    return 'AuthenticationEvent.updateCountdown(value: $value)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateCountdownImpl &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateCountdownImplCopyWith<_$UpdateCountdownImpl> get copyWith =>
      __$$UpdateCountdownImplCopyWithImpl<_$UpdateCountdownImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return updateCountdown(value);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return updateCountdown?.call(value);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (updateCountdown != null) {
      return updateCountdown(value);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return updateCountdown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return updateCountdown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (updateCountdown != null) {
      return updateCountdown(this);
    }
    return orElse();
  }
}

abstract class _UpdateCountdown implements AuthenticationEvent {
  const factory _UpdateCountdown(final int value) = _$UpdateCountdownImpl;

  int get value;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateCountdownImplCopyWith<_$UpdateCountdownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GenerateOtpImplCopyWith<$Res> {
  factory _$$GenerateOtpImplCopyWith(
          _$GenerateOtpImpl value, $Res Function(_$GenerateOtpImpl) then) =
      __$$GenerateOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String mobile});
}

/// @nodoc
class __$$GenerateOtpImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$GenerateOtpImpl>
    implements _$$GenerateOtpImplCopyWith<$Res> {
  __$$GenerateOtpImplCopyWithImpl(
      _$GenerateOtpImpl _value, $Res Function(_$GenerateOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobile = null,
  }) {
    return _then(_$GenerateOtpImpl(
      mobile: null == mobile
          ? _value.mobile
          : mobile // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GenerateOtpImpl implements GenerateOtp {
  const _$GenerateOtpImpl({required this.mobile});

  @override
  final String mobile;

  @override
  String toString() {
    return 'AuthenticationEvent.generateOtp(mobile: $mobile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerateOtpImpl &&
            (identical(other.mobile, mobile) || other.mobile == mobile));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mobile);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerateOtpImplCopyWith<_$GenerateOtpImpl> get copyWith =>
      __$$GenerateOtpImplCopyWithImpl<_$GenerateOtpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return generateOtp(mobile);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return generateOtp?.call(mobile);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (generateOtp != null) {
      return generateOtp(mobile);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return generateOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return generateOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (generateOtp != null) {
      return generateOtp(this);
    }
    return orElse();
  }
}

abstract class GenerateOtp implements AuthenticationEvent {
  const factory GenerateOtp({required final String mobile}) = _$GenerateOtpImpl;

  String get mobile;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerateOtpImplCopyWith<_$GenerateOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyOtpImplCopyWith<$Res> {
  factory _$$VerifyOtpImplCopyWith(
          _$VerifyOtpImpl value, $Res Function(_$VerifyOtpImpl) then) =
      __$$VerifyOtpImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String mobile, String otp});
}

/// @nodoc
class __$$VerifyOtpImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$VerifyOtpImpl>
    implements _$$VerifyOtpImplCopyWith<$Res> {
  __$$VerifyOtpImplCopyWithImpl(
      _$VerifyOtpImpl _value, $Res Function(_$VerifyOtpImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mobile = null,
    Object? otp = null,
  }) {
    return _then(_$VerifyOtpImpl(
      mobile: null == mobile
          ? _value.mobile
          : mobile // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VerifyOtpImpl implements VerifyOtp {
  const _$VerifyOtpImpl({required this.mobile, required this.otp});

  @override
  final String mobile;
  @override
  final String otp;

  @override
  String toString() {
    return 'AuthenticationEvent.verifyOtp(mobile: $mobile, otp: $otp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpImpl &&
            (identical(other.mobile, mobile) || other.mobile == mobile) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @override
  int get hashCode => Object.hash(runtimeType, mobile, otp);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpImplCopyWith<_$VerifyOtpImpl> get copyWith =>
      __$$VerifyOtpImplCopyWithImpl<_$VerifyOtpImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return verifyOtp(mobile, otp);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return verifyOtp?.call(mobile, otp);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (verifyOtp != null) {
      return verifyOtp(mobile, otp);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return verifyOtp(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return verifyOtp?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (verifyOtp != null) {
      return verifyOtp(this);
    }
    return orElse();
  }
}

abstract class VerifyOtp implements AuthenticationEvent {
  const factory VerifyOtp(
      {required final String mobile,
      required final String otp}) = _$VerifyOtpImpl;

  String get mobile;
  String get otp;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyOtpImplCopyWith<_$VerifyOtpImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ClearOtpRequestedImplCopyWith<$Res> {
  factory _$$ClearOtpRequestedImplCopyWith(_$ClearOtpRequestedImpl value,
          $Res Function(_$ClearOtpRequestedImpl) then) =
      __$$ClearOtpRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearOtpRequestedImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$ClearOtpRequestedImpl>
    implements _$$ClearOtpRequestedImplCopyWith<$Res> {
  __$$ClearOtpRequestedImplCopyWithImpl(_$ClearOtpRequestedImpl _value,
      $Res Function(_$ClearOtpRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearOtpRequestedImpl implements ClearOtpRequested {
  const _$ClearOtpRequestedImpl();

  @override
  String toString() {
    return 'AuthenticationEvent.clearOtpRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearOtpRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return clearOtpRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return clearOtpRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (clearOtpRequested != null) {
      return clearOtpRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return clearOtpRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return clearOtpRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (clearOtpRequested != null) {
      return clearOtpRequested(this);
    }
    return orElse();
  }
}

abstract class ClearOtpRequested implements AuthenticationEvent {
  const factory ClearOtpRequested() = _$ClearOtpRequestedImpl;
}

/// @nodoc
abstract class _$$GetAllServiceRequestedImplCopyWith<$Res> {
  factory _$$GetAllServiceRequestedImplCopyWith(
          _$GetAllServiceRequestedImpl value,
          $Res Function(_$GetAllServiceRequestedImpl) then) =
      __$$GetAllServiceRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetAllServiceRequestedImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res,
        _$GetAllServiceRequestedImpl>
    implements _$$GetAllServiceRequestedImplCopyWith<$Res> {
  __$$GetAllServiceRequestedImplCopyWithImpl(
      _$GetAllServiceRequestedImpl _value,
      $Res Function(_$GetAllServiceRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetAllServiceRequestedImpl implements GetAllServiceRequested {
  const _$GetAllServiceRequestedImpl();

  @override
  String toString() {
    return 'AuthenticationEvent.getAllServiceRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetAllServiceRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return getAllServiceRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return getAllServiceRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (getAllServiceRequested != null) {
      return getAllServiceRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return getAllServiceRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return getAllServiceRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (getAllServiceRequested != null) {
      return getAllServiceRequested(this);
    }
    return orElse();
  }
}

abstract class GetAllServiceRequested implements AuthenticationEvent {
  const factory GetAllServiceRequested() = _$GetAllServiceRequestedImpl;
}

/// @nodoc
abstract class _$$RegisterVendorImplCopyWith<$Res> {
  factory _$$RegisterVendorImplCopyWith(_$RegisterVendorImpl value,
          $Res Function(_$RegisterVendorImpl) then) =
      __$$RegisterVendorImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String vendorName,
      int serviceId,
      int? categoryId,
      String ownerName,
      String regMobileNo,
      String email,
      String? altNo,
      int cityId,
      int areaId,
      double latitude,
      double longitude,
      File? logo});
}

/// @nodoc
class __$$RegisterVendorImplCopyWithImpl<$Res>
    extends _$AuthenticationEventCopyWithImpl<$Res, _$RegisterVendorImpl>
    implements _$$RegisterVendorImplCopyWith<$Res> {
  __$$RegisterVendorImplCopyWithImpl(
      _$RegisterVendorImpl _value, $Res Function(_$RegisterVendorImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? vendorName = null,
    Object? serviceId = null,
    Object? categoryId = freezed,
    Object? ownerName = null,
    Object? regMobileNo = null,
    Object? email = null,
    Object? altNo = freezed,
    Object? cityId = null,
    Object? areaId = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? logo = freezed,
  }) {
    return _then(_$RegisterVendorImpl(
      vendorName: null == vendorName
          ? _value.vendorName
          : vendorName // ignore: cast_nullable_to_non_nullable
              as String,
      serviceId: null == serviceId
          ? _value.serviceId
          : serviceId // ignore: cast_nullable_to_non_nullable
              as int,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      ownerName: null == ownerName
          ? _value.ownerName
          : ownerName // ignore: cast_nullable_to_non_nullable
              as String,
      regMobileNo: null == regMobileNo
          ? _value.regMobileNo
          : regMobileNo // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      altNo: freezed == altNo
          ? _value.altNo
          : altNo // ignore: cast_nullable_to_non_nullable
              as String?,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
      areaId: null == areaId
          ? _value.areaId
          : areaId // ignore: cast_nullable_to_non_nullable
              as int,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      logo: freezed == logo
          ? _value.logo
          : logo // ignore: cast_nullable_to_non_nullable
              as File?,
    ));
  }
}

/// @nodoc

class _$RegisterVendorImpl implements RegisterVendor {
  const _$RegisterVendorImpl(
      {required this.vendorName,
      required this.serviceId,
      this.categoryId,
      required this.ownerName,
      required this.regMobileNo,
      required this.email,
      this.altNo,
      required this.cityId,
      required this.areaId,
      required this.latitude,
      required this.longitude,
      this.logo});

  @override
  final String vendorName;
  @override
  final int serviceId;
  @override
  final int? categoryId;
  @override
  final String ownerName;
  @override
  final String regMobileNo;
  @override
  final String email;
  @override
  final String? altNo;
  @override
  final int cityId;
  @override
  final int areaId;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final File? logo;

  @override
  String toString() {
    return 'AuthenticationEvent.registerVendor(vendorName: $vendorName, serviceId: $serviceId, categoryId: $categoryId, ownerName: $ownerName, regMobileNo: $regMobileNo, email: $email, altNo: $altNo, cityId: $cityId, areaId: $areaId, latitude: $latitude, longitude: $longitude, logo: $logo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterVendorImpl &&
            (identical(other.vendorName, vendorName) ||
                other.vendorName == vendorName) &&
            (identical(other.serviceId, serviceId) ||
                other.serviceId == serviceId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.ownerName, ownerName) ||
                other.ownerName == ownerName) &&
            (identical(other.regMobileNo, regMobileNo) ||
                other.regMobileNo == regMobileNo) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.altNo, altNo) || other.altNo == altNo) &&
            (identical(other.cityId, cityId) || other.cityId == cityId) &&
            (identical(other.areaId, areaId) || other.areaId == areaId) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.logo, logo) || other.logo == logo));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      vendorName,
      serviceId,
      categoryId,
      ownerName,
      regMobileNo,
      email,
      altNo,
      cityId,
      areaId,
      latitude,
      longitude,
      logo);

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterVendorImplCopyWith<_$RegisterVendorImpl> get copyWith =>
      __$$RegisterVendorImplCopyWithImpl<_$RegisterVendorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String value) emailChanged,
    required TResult Function(String value) passwordChanged,
    required TResult Function() emailLoginPressed,
    required TResult Function() loader,
    required TResult Function(String value) otpChanged,
    required TResult Function() resendOtp,
    required TResult Function(int value) updateCountdown,
    required TResult Function(String mobile) generateOtp,
    required TResult Function(String mobile, String otp) verifyOtp,
    required TResult Function() clearOtpRequested,
    required TResult Function() getAllServiceRequested,
    required TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)
        registerVendor,
  }) {
    return registerVendor(vendorName, serviceId, categoryId, ownerName,
        regMobileNo, email, altNo, cityId, areaId, latitude, longitude, logo);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String value)? emailChanged,
    TResult? Function(String value)? passwordChanged,
    TResult? Function()? emailLoginPressed,
    TResult? Function()? loader,
    TResult? Function(String value)? otpChanged,
    TResult? Function()? resendOtp,
    TResult? Function(int value)? updateCountdown,
    TResult? Function(String mobile)? generateOtp,
    TResult? Function(String mobile, String otp)? verifyOtp,
    TResult? Function()? clearOtpRequested,
    TResult? Function()? getAllServiceRequested,
    TResult? Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
  }) {
    return registerVendor?.call(vendorName, serviceId, categoryId, ownerName,
        regMobileNo, email, altNo, cityId, areaId, latitude, longitude, logo);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String value)? emailChanged,
    TResult Function(String value)? passwordChanged,
    TResult Function()? emailLoginPressed,
    TResult Function()? loader,
    TResult Function(String value)? otpChanged,
    TResult Function()? resendOtp,
    TResult Function(int value)? updateCountdown,
    TResult Function(String mobile)? generateOtp,
    TResult Function(String mobile, String otp)? verifyOtp,
    TResult Function()? clearOtpRequested,
    TResult Function()? getAllServiceRequested,
    TResult Function(
            String vendorName,
            int serviceId,
            int? categoryId,
            String ownerName,
            String regMobileNo,
            String email,
            String? altNo,
            int cityId,
            int areaId,
            double latitude,
            double longitude,
            File? logo)?
        registerVendor,
    required TResult orElse(),
  }) {
    if (registerVendor != null) {
      return registerVendor(vendorName, serviceId, categoryId, ownerName,
          regMobileNo, email, altNo, cityId, areaId, latitude, longitude, logo);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(EmailChanged value) emailChanged,
    required TResult Function(PasswordChanged value) passwordChanged,
    required TResult Function(EmailLoginPressed value) emailLoginPressed,
    required TResult Function(Circle value) loader,
    required TResult Function(OtpChanged value) otpChanged,
    required TResult Function(ResendOtp value) resendOtp,
    required TResult Function(_UpdateCountdown value) updateCountdown,
    required TResult Function(GenerateOtp value) generateOtp,
    required TResult Function(VerifyOtp value) verifyOtp,
    required TResult Function(ClearOtpRequested value) clearOtpRequested,
    required TResult Function(GetAllServiceRequested value)
        getAllServiceRequested,
    required TResult Function(RegisterVendor value) registerVendor,
  }) {
    return registerVendor(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(EmailChanged value)? emailChanged,
    TResult? Function(PasswordChanged value)? passwordChanged,
    TResult? Function(EmailLoginPressed value)? emailLoginPressed,
    TResult? Function(Circle value)? loader,
    TResult? Function(OtpChanged value)? otpChanged,
    TResult? Function(ResendOtp value)? resendOtp,
    TResult? Function(_UpdateCountdown value)? updateCountdown,
    TResult? Function(GenerateOtp value)? generateOtp,
    TResult? Function(VerifyOtp value)? verifyOtp,
    TResult? Function(ClearOtpRequested value)? clearOtpRequested,
    TResult? Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult? Function(RegisterVendor value)? registerVendor,
  }) {
    return registerVendor?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(EmailChanged value)? emailChanged,
    TResult Function(PasswordChanged value)? passwordChanged,
    TResult Function(EmailLoginPressed value)? emailLoginPressed,
    TResult Function(Circle value)? loader,
    TResult Function(OtpChanged value)? otpChanged,
    TResult Function(ResendOtp value)? resendOtp,
    TResult Function(_UpdateCountdown value)? updateCountdown,
    TResult Function(GenerateOtp value)? generateOtp,
    TResult Function(VerifyOtp value)? verifyOtp,
    TResult Function(ClearOtpRequested value)? clearOtpRequested,
    TResult Function(GetAllServiceRequested value)? getAllServiceRequested,
    TResult Function(RegisterVendor value)? registerVendor,
    required TResult orElse(),
  }) {
    if (registerVendor != null) {
      return registerVendor(this);
    }
    return orElse();
  }
}

abstract class RegisterVendor implements AuthenticationEvent {
  const factory RegisterVendor(
      {required final String vendorName,
      required final int serviceId,
      final int? categoryId,
      required final String ownerName,
      required final String regMobileNo,
      required final String email,
      final String? altNo,
      required final int cityId,
      required final int areaId,
      required final double latitude,
      required final double longitude,
      final File? logo}) = _$RegisterVendorImpl;

  String get vendorName;
  int get serviceId;
  int? get categoryId;
  String get ownerName;
  String get regMobileNo;
  String get email;
  String? get altNo;
  int get cityId;
  int get areaId;
  double get latitude;
  double get longitude;
  File? get logo;

  /// Create a copy of AuthenticationEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisterVendorImplCopyWith<_$RegisterVendorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AuthenticationState {
  bool get loading => throw _privateConstructorUsedError;
  AutovalidateMode get autovalidateMode => throw _privateConstructorUsedError;
  String get otpValue => throw _privateConstructorUsedError;
  String? get otpErrorText => throw _privateConstructorUsedError;
  int get countdownSeconds => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  Option<Either<MainFailure, LoginResponseModel>> get loginResult =>
      throw _privateConstructorUsedError;
  bool get otpRequested => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  List<Map<String, dynamic>>? get services =>
      throw _privateConstructorUsedError;
  Option<Either<MainFailure, VendorRegistrationResponseModel>>
      get vendorRegistrationResult => throw _privateConstructorUsedError;

  /// Create a copy of AuthenticationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthenticationStateCopyWith<AuthenticationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthenticationStateCopyWith<$Res> {
  factory $AuthenticationStateCopyWith(
          AuthenticationState value, $Res Function(AuthenticationState) then) =
      _$AuthenticationStateCopyWithImpl<$Res, AuthenticationState>;
  @useResult
  $Res call(
      {bool loading,
      AutovalidateMode autovalidateMode,
      String otpValue,
      String? otpErrorText,
      int countdownSeconds,
      String email,
      String password,
      String phone,
      Option<Either<MainFailure, LoginResponseModel>> loginResult,
      bool otpRequested,
      String? errorMessage,
      List<Map<String, dynamic>>? services,
      Option<Either<MainFailure, VendorRegistrationResponseModel>>
          vendorRegistrationResult});
}

/// @nodoc
class _$AuthenticationStateCopyWithImpl<$Res, $Val extends AuthenticationState>
    implements $AuthenticationStateCopyWith<$Res> {
  _$AuthenticationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthenticationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? autovalidateMode = null,
    Object? otpValue = null,
    Object? otpErrorText = freezed,
    Object? countdownSeconds = null,
    Object? email = null,
    Object? password = null,
    Object? phone = null,
    Object? loginResult = null,
    Object? otpRequested = null,
    Object? errorMessage = freezed,
    Object? services = freezed,
    Object? vendorRegistrationResult = null,
  }) {
    return _then(_value.copyWith(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      autovalidateMode: null == autovalidateMode
          ? _value.autovalidateMode
          : autovalidateMode // ignore: cast_nullable_to_non_nullable
              as AutovalidateMode,
      otpValue: null == otpValue
          ? _value.otpValue
          : otpValue // ignore: cast_nullable_to_non_nullable
              as String,
      otpErrorText: freezed == otpErrorText
          ? _value.otpErrorText
          : otpErrorText // ignore: cast_nullable_to_non_nullable
              as String?,
      countdownSeconds: null == countdownSeconds
          ? _value.countdownSeconds
          : countdownSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      loginResult: null == loginResult
          ? _value.loginResult
          : loginResult // ignore: cast_nullable_to_non_nullable
              as Option<Either<MainFailure, LoginResponseModel>>,
      otpRequested: null == otpRequested
          ? _value.otpRequested
          : otpRequested // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      services: freezed == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>?,
      vendorRegistrationResult: null == vendorRegistrationResult
          ? _value.vendorRegistrationResult
          : vendorRegistrationResult // ignore: cast_nullable_to_non_nullable
              as Option<Either<MainFailure, VendorRegistrationResponseModel>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthenticationStateImplCopyWith<$Res>
    implements $AuthenticationStateCopyWith<$Res> {
  factory _$$AuthenticationStateImplCopyWith(_$AuthenticationStateImpl value,
          $Res Function(_$AuthenticationStateImpl) then) =
      __$$AuthenticationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      AutovalidateMode autovalidateMode,
      String otpValue,
      String? otpErrorText,
      int countdownSeconds,
      String email,
      String password,
      String phone,
      Option<Either<MainFailure, LoginResponseModel>> loginResult,
      bool otpRequested,
      String? errorMessage,
      List<Map<String, dynamic>>? services,
      Option<Either<MainFailure, VendorRegistrationResponseModel>>
          vendorRegistrationResult});
}

/// @nodoc
class __$$AuthenticationStateImplCopyWithImpl<$Res>
    extends _$AuthenticationStateCopyWithImpl<$Res, _$AuthenticationStateImpl>
    implements _$$AuthenticationStateImplCopyWith<$Res> {
  __$$AuthenticationStateImplCopyWithImpl(_$AuthenticationStateImpl _value,
      $Res Function(_$AuthenticationStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthenticationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? autovalidateMode = null,
    Object? otpValue = null,
    Object? otpErrorText = freezed,
    Object? countdownSeconds = null,
    Object? email = null,
    Object? password = null,
    Object? phone = null,
    Object? loginResult = null,
    Object? otpRequested = null,
    Object? errorMessage = freezed,
    Object? services = freezed,
    Object? vendorRegistrationResult = null,
  }) {
    return _then(_$AuthenticationStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      autovalidateMode: null == autovalidateMode
          ? _value.autovalidateMode
          : autovalidateMode // ignore: cast_nullable_to_non_nullable
              as AutovalidateMode,
      otpValue: null == otpValue
          ? _value.otpValue
          : otpValue // ignore: cast_nullable_to_non_nullable
              as String,
      otpErrorText: freezed == otpErrorText
          ? _value.otpErrorText
          : otpErrorText // ignore: cast_nullable_to_non_nullable
              as String?,
      countdownSeconds: null == countdownSeconds
          ? _value.countdownSeconds
          : countdownSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      loginResult: null == loginResult
          ? _value.loginResult
          : loginResult // ignore: cast_nullable_to_non_nullable
              as Option<Either<MainFailure, LoginResponseModel>>,
      otpRequested: null == otpRequested
          ? _value.otpRequested
          : otpRequested // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      services: freezed == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as List<Map<String, dynamic>>?,
      vendorRegistrationResult: null == vendorRegistrationResult
          ? _value.vendorRegistrationResult
          : vendorRegistrationResult // ignore: cast_nullable_to_non_nullable
              as Option<Either<MainFailure, VendorRegistrationResponseModel>>,
    ));
  }
}

/// @nodoc

class _$AuthenticationStateImpl implements _AuthenticationState {
  const _$AuthenticationStateImpl(
      {required this.loading,
      required this.autovalidateMode,
      required this.otpValue,
      required this.otpErrorText,
      required this.countdownSeconds,
      required this.email,
      required this.password,
      required this.phone,
      required this.loginResult,
      required this.otpRequested,
      this.errorMessage,
      final List<Map<String, dynamic>>? services,
      required this.vendorRegistrationResult})
      : _services = services;

  @override
  final bool loading;
  @override
  final AutovalidateMode autovalidateMode;
  @override
  final String otpValue;
  @override
  final String? otpErrorText;
  @override
  final int countdownSeconds;
  @override
  final String email;
  @override
  final String password;
  @override
  final String phone;
  @override
  final Option<Either<MainFailure, LoginResponseModel>> loginResult;
  @override
  final bool otpRequested;
  @override
  final String? errorMessage;
  final List<Map<String, dynamic>>? _services;
  @override
  List<Map<String, dynamic>>? get services {
    final value = _services;
    if (value == null) return null;
    if (_services is EqualUnmodifiableListView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Option<Either<MainFailure, VendorRegistrationResponseModel>>
      vendorRegistrationResult;

  @override
  String toString() {
    return 'AuthenticationState(loading: $loading, autovalidateMode: $autovalidateMode, otpValue: $otpValue, otpErrorText: $otpErrorText, countdownSeconds: $countdownSeconds, email: $email, password: $password, phone: $phone, loginResult: $loginResult, otpRequested: $otpRequested, errorMessage: $errorMessage, services: $services, vendorRegistrationResult: $vendorRegistrationResult)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthenticationStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.autovalidateMode, autovalidateMode) ||
                other.autovalidateMode == autovalidateMode) &&
            (identical(other.otpValue, otpValue) ||
                other.otpValue == otpValue) &&
            (identical(other.otpErrorText, otpErrorText) ||
                other.otpErrorText == otpErrorText) &&
            (identical(other.countdownSeconds, countdownSeconds) ||
                other.countdownSeconds == countdownSeconds) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.loginResult, loginResult) ||
                other.loginResult == loginResult) &&
            (identical(other.otpRequested, otpRequested) ||
                other.otpRequested == otpRequested) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(
                    other.vendorRegistrationResult, vendorRegistrationResult) ||
                other.vendorRegistrationResult == vendorRegistrationResult));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      autovalidateMode,
      otpValue,
      otpErrorText,
      countdownSeconds,
      email,
      password,
      phone,
      loginResult,
      otpRequested,
      errorMessage,
      const DeepCollectionEquality().hash(_services),
      vendorRegistrationResult);

  /// Create a copy of AuthenticationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthenticationStateImplCopyWith<_$AuthenticationStateImpl> get copyWith =>
      __$$AuthenticationStateImplCopyWithImpl<_$AuthenticationStateImpl>(
          this, _$identity);
}

abstract class _AuthenticationState implements AuthenticationState {
  const factory _AuthenticationState(
      {required final bool loading,
      required final AutovalidateMode autovalidateMode,
      required final String otpValue,
      required final String? otpErrorText,
      required final int countdownSeconds,
      required final String email,
      required final String password,
      required final String phone,
      required final Option<Either<MainFailure, LoginResponseModel>>
          loginResult,
      required final bool otpRequested,
      final String? errorMessage,
      final List<Map<String, dynamic>>? services,
      required final Option<
              Either<MainFailure, VendorRegistrationResponseModel>>
          vendorRegistrationResult}) = _$AuthenticationStateImpl;

  @override
  bool get loading;
  @override
  AutovalidateMode get autovalidateMode;
  @override
  String get otpValue;
  @override
  String? get otpErrorText;
  @override
  int get countdownSeconds;
  @override
  String get email;
  @override
  String get password;
  @override
  String get phone;
  @override
  Option<Either<MainFailure, LoginResponseModel>> get loginResult;
  @override
  bool get otpRequested;
  @override
  String? get errorMessage;
  @override
  List<Map<String, dynamic>>? get services;
  @override
  Option<Either<MainFailure, VendorRegistrationResponseModel>>
      get vendorRegistrationResult;

  /// Create a copy of AuthenticationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthenticationStateImplCopyWith<_$AuthenticationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
