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
mixin _$AuthenticationState {
  bool get loading => throw _privateConstructorUsedError;
  AutovalidateMode get autovalidateMode => throw _privateConstructorUsedError;
  String get otpValue => throw _privateConstructorUsedError;
  String? get otpErrorText => throw _privateConstructorUsedError;
  int get countdownSeconds => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  Option<Either<MainFailure, LoginResponseModel>> get loginResult =>
      throw _privateConstructorUsedError;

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
      Option<Either<MainFailure, LoginResponseModel>> loginResult});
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
    Object? loginResult = null,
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
      loginResult: null == loginResult
          ? _value.loginResult
          : loginResult // ignore: cast_nullable_to_non_nullable
              as Option<Either<MainFailure, LoginResponseModel>>,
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
      Option<Either<MainFailure, LoginResponseModel>> loginResult});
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
    Object? loginResult = null,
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
      loginResult: null == loginResult
          ? _value.loginResult
          : loginResult // ignore: cast_nullable_to_non_nullable
              as Option<Either<MainFailure, LoginResponseModel>>,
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
      required this.loginResult});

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
  final Option<Either<MainFailure, LoginResponseModel>> loginResult;

  @override
  String toString() {
    return 'AuthenticationState(loading: $loading, autovalidateMode: $autovalidateMode, otpValue: $otpValue, otpErrorText: $otpErrorText, countdownSeconds: $countdownSeconds, email: $email, password: $password, loginResult: $loginResult)';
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
            (identical(other.loginResult, loginResult) ||
                other.loginResult == loginResult));
  }

  @override
  int get hashCode => Object.hash(runtimeType, loading, autovalidateMode,
      otpValue, otpErrorText, countdownSeconds, email, password, loginResult);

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
      required final Option<Either<MainFailure, LoginResponseModel>>
          loginResult}) = _$AuthenticationStateImpl;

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
  Option<Either<MainFailure, LoginResponseModel>> get loginResult;

  /// Create a copy of AuthenticationState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthenticationStateImplCopyWith<_$AuthenticationStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
