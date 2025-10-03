// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeBlocEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadHomeData,
    required TResult Function(int index) updateReasonIndex,
    required TResult Function(int index) changeTabIndex,
    required TResult Function() started,
    required TResult Function(int status) changeVendorStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadHomeData,
    TResult? Function(int index)? updateReasonIndex,
    TResult? Function(int index)? changeTabIndex,
    TResult? Function()? started,
    TResult? Function(int status)? changeVendorStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadHomeData,
    TResult Function(int index)? updateReasonIndex,
    TResult Function(int index)? changeTabIndex,
    TResult Function()? started,
    TResult Function(int status)? changeVendorStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadHomeData value) loadHomeData,
    required TResult Function(UpdateReasonIndex value) updateReasonIndex,
    required TResult Function(ChangeTabIndex value) changeTabIndex,
    required TResult Function(_Started value) started,
    required TResult Function(ChangeVendorStatus value) changeVendorStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadHomeData value)? loadHomeData,
    TResult? Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult? Function(ChangeTabIndex value)? changeTabIndex,
    TResult? Function(_Started value)? started,
    TResult? Function(ChangeVendorStatus value)? changeVendorStatus,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadHomeData value)? loadHomeData,
    TResult Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult Function(ChangeTabIndex value)? changeTabIndex,
    TResult Function(_Started value)? started,
    TResult Function(ChangeVendorStatus value)? changeVendorStatus,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeBlocEventCopyWith<$Res> {
  factory $HomeBlocEventCopyWith(
          HomeBlocEvent value, $Res Function(HomeBlocEvent) then) =
      _$HomeBlocEventCopyWithImpl<$Res, HomeBlocEvent>;
}

/// @nodoc
class _$HomeBlocEventCopyWithImpl<$Res, $Val extends HomeBlocEvent>
    implements $HomeBlocEventCopyWith<$Res> {
  _$HomeBlocEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$LoadHomeDataImplCopyWith<$Res> {
  factory _$$LoadHomeDataImplCopyWith(
          _$LoadHomeDataImpl value, $Res Function(_$LoadHomeDataImpl) then) =
      __$$LoadHomeDataImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadHomeDataImplCopyWithImpl<$Res>
    extends _$HomeBlocEventCopyWithImpl<$Res, _$LoadHomeDataImpl>
    implements _$$LoadHomeDataImplCopyWith<$Res> {
  __$$LoadHomeDataImplCopyWithImpl(
      _$LoadHomeDataImpl _value, $Res Function(_$LoadHomeDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadHomeDataImpl implements LoadHomeData {
  const _$LoadHomeDataImpl();

  @override
  String toString() {
    return 'HomeBlocEvent.loadHomeData()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadHomeDataImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadHomeData,
    required TResult Function(int index) updateReasonIndex,
    required TResult Function(int index) changeTabIndex,
    required TResult Function() started,
    required TResult Function(int status) changeVendorStatus,
  }) {
    return loadHomeData();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadHomeData,
    TResult? Function(int index)? updateReasonIndex,
    TResult? Function(int index)? changeTabIndex,
    TResult? Function()? started,
    TResult? Function(int status)? changeVendorStatus,
  }) {
    return loadHomeData?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadHomeData,
    TResult Function(int index)? updateReasonIndex,
    TResult Function(int index)? changeTabIndex,
    TResult Function()? started,
    TResult Function(int status)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (loadHomeData != null) {
      return loadHomeData();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadHomeData value) loadHomeData,
    required TResult Function(UpdateReasonIndex value) updateReasonIndex,
    required TResult Function(ChangeTabIndex value) changeTabIndex,
    required TResult Function(_Started value) started,
    required TResult Function(ChangeVendorStatus value) changeVendorStatus,
  }) {
    return loadHomeData(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadHomeData value)? loadHomeData,
    TResult? Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult? Function(ChangeTabIndex value)? changeTabIndex,
    TResult? Function(_Started value)? started,
    TResult? Function(ChangeVendorStatus value)? changeVendorStatus,
  }) {
    return loadHomeData?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadHomeData value)? loadHomeData,
    TResult Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult Function(ChangeTabIndex value)? changeTabIndex,
    TResult Function(_Started value)? started,
    TResult Function(ChangeVendorStatus value)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (loadHomeData != null) {
      return loadHomeData(this);
    }
    return orElse();
  }
}

abstract class LoadHomeData implements HomeBlocEvent {
  const factory LoadHomeData() = _$LoadHomeDataImpl;
}

/// @nodoc
abstract class _$$UpdateReasonIndexImplCopyWith<$Res> {
  factory _$$UpdateReasonIndexImplCopyWith(_$UpdateReasonIndexImpl value,
          $Res Function(_$UpdateReasonIndexImpl) then) =
      __$$UpdateReasonIndexImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index});
}

/// @nodoc
class __$$UpdateReasonIndexImplCopyWithImpl<$Res>
    extends _$HomeBlocEventCopyWithImpl<$Res, _$UpdateReasonIndexImpl>
    implements _$$UpdateReasonIndexImplCopyWith<$Res> {
  __$$UpdateReasonIndexImplCopyWithImpl(_$UpdateReasonIndexImpl _value,
      $Res Function(_$UpdateReasonIndexImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
  }) {
    return _then(_$UpdateReasonIndexImpl(
      null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$UpdateReasonIndexImpl implements UpdateReasonIndex {
  const _$UpdateReasonIndexImpl(this.index);

  @override
  final int index;

  @override
  String toString() {
    return 'HomeBlocEvent.updateReasonIndex(index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateReasonIndexImpl &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateReasonIndexImplCopyWith<_$UpdateReasonIndexImpl> get copyWith =>
      __$$UpdateReasonIndexImplCopyWithImpl<_$UpdateReasonIndexImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadHomeData,
    required TResult Function(int index) updateReasonIndex,
    required TResult Function(int index) changeTabIndex,
    required TResult Function() started,
    required TResult Function(int status) changeVendorStatus,
  }) {
    return updateReasonIndex(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadHomeData,
    TResult? Function(int index)? updateReasonIndex,
    TResult? Function(int index)? changeTabIndex,
    TResult? Function()? started,
    TResult? Function(int status)? changeVendorStatus,
  }) {
    return updateReasonIndex?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadHomeData,
    TResult Function(int index)? updateReasonIndex,
    TResult Function(int index)? changeTabIndex,
    TResult Function()? started,
    TResult Function(int status)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (updateReasonIndex != null) {
      return updateReasonIndex(index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadHomeData value) loadHomeData,
    required TResult Function(UpdateReasonIndex value) updateReasonIndex,
    required TResult Function(ChangeTabIndex value) changeTabIndex,
    required TResult Function(_Started value) started,
    required TResult Function(ChangeVendorStatus value) changeVendorStatus,
  }) {
    return updateReasonIndex(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadHomeData value)? loadHomeData,
    TResult? Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult? Function(ChangeTabIndex value)? changeTabIndex,
    TResult? Function(_Started value)? started,
    TResult? Function(ChangeVendorStatus value)? changeVendorStatus,
  }) {
    return updateReasonIndex?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadHomeData value)? loadHomeData,
    TResult Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult Function(ChangeTabIndex value)? changeTabIndex,
    TResult Function(_Started value)? started,
    TResult Function(ChangeVendorStatus value)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (updateReasonIndex != null) {
      return updateReasonIndex(this);
    }
    return orElse();
  }
}

abstract class UpdateReasonIndex implements HomeBlocEvent {
  const factory UpdateReasonIndex(final int index) = _$UpdateReasonIndexImpl;

  int get index;

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateReasonIndexImplCopyWith<_$UpdateReasonIndexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChangeTabIndexImplCopyWith<$Res> {
  factory _$$ChangeTabIndexImplCopyWith(_$ChangeTabIndexImpl value,
          $Res Function(_$ChangeTabIndexImpl) then) =
      __$$ChangeTabIndexImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index});
}

/// @nodoc
class __$$ChangeTabIndexImplCopyWithImpl<$Res>
    extends _$HomeBlocEventCopyWithImpl<$Res, _$ChangeTabIndexImpl>
    implements _$$ChangeTabIndexImplCopyWith<$Res> {
  __$$ChangeTabIndexImplCopyWithImpl(
      _$ChangeTabIndexImpl _value, $Res Function(_$ChangeTabIndexImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
  }) {
    return _then(_$ChangeTabIndexImpl(
      null == index
          ? _value.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ChangeTabIndexImpl implements ChangeTabIndex {
  const _$ChangeTabIndexImpl(this.index);

  @override
  final int index;

  @override
  String toString() {
    return 'HomeBlocEvent.changeTabIndex(index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeTabIndexImpl &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeTabIndexImplCopyWith<_$ChangeTabIndexImpl> get copyWith =>
      __$$ChangeTabIndexImplCopyWithImpl<_$ChangeTabIndexImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadHomeData,
    required TResult Function(int index) updateReasonIndex,
    required TResult Function(int index) changeTabIndex,
    required TResult Function() started,
    required TResult Function(int status) changeVendorStatus,
  }) {
    return changeTabIndex(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadHomeData,
    TResult? Function(int index)? updateReasonIndex,
    TResult? Function(int index)? changeTabIndex,
    TResult? Function()? started,
    TResult? Function(int status)? changeVendorStatus,
  }) {
    return changeTabIndex?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadHomeData,
    TResult Function(int index)? updateReasonIndex,
    TResult Function(int index)? changeTabIndex,
    TResult Function()? started,
    TResult Function(int status)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (changeTabIndex != null) {
      return changeTabIndex(index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadHomeData value) loadHomeData,
    required TResult Function(UpdateReasonIndex value) updateReasonIndex,
    required TResult Function(ChangeTabIndex value) changeTabIndex,
    required TResult Function(_Started value) started,
    required TResult Function(ChangeVendorStatus value) changeVendorStatus,
  }) {
    return changeTabIndex(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadHomeData value)? loadHomeData,
    TResult? Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult? Function(ChangeTabIndex value)? changeTabIndex,
    TResult? Function(_Started value)? started,
    TResult? Function(ChangeVendorStatus value)? changeVendorStatus,
  }) {
    return changeTabIndex?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadHomeData value)? loadHomeData,
    TResult Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult Function(ChangeTabIndex value)? changeTabIndex,
    TResult Function(_Started value)? started,
    TResult Function(ChangeVendorStatus value)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (changeTabIndex != null) {
      return changeTabIndex(this);
    }
    return orElse();
  }
}

abstract class ChangeTabIndex implements HomeBlocEvent {
  const factory ChangeTabIndex(final int index) = _$ChangeTabIndexImpl;

  int get index;

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeTabIndexImplCopyWith<_$ChangeTabIndexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$HomeBlocEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'HomeBlocEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadHomeData,
    required TResult Function(int index) updateReasonIndex,
    required TResult Function(int index) changeTabIndex,
    required TResult Function() started,
    required TResult Function(int status) changeVendorStatus,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadHomeData,
    TResult? Function(int index)? updateReasonIndex,
    TResult? Function(int index)? changeTabIndex,
    TResult? Function()? started,
    TResult? Function(int status)? changeVendorStatus,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadHomeData,
    TResult Function(int index)? updateReasonIndex,
    TResult Function(int index)? changeTabIndex,
    TResult Function()? started,
    TResult Function(int status)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadHomeData value) loadHomeData,
    required TResult Function(UpdateReasonIndex value) updateReasonIndex,
    required TResult Function(ChangeTabIndex value) changeTabIndex,
    required TResult Function(_Started value) started,
    required TResult Function(ChangeVendorStatus value) changeVendorStatus,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadHomeData value)? loadHomeData,
    TResult? Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult? Function(ChangeTabIndex value)? changeTabIndex,
    TResult? Function(_Started value)? started,
    TResult? Function(ChangeVendorStatus value)? changeVendorStatus,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadHomeData value)? loadHomeData,
    TResult Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult Function(ChangeTabIndex value)? changeTabIndex,
    TResult Function(_Started value)? started,
    TResult Function(ChangeVendorStatus value)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements HomeBlocEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$ChangeVendorStatusImplCopyWith<$Res> {
  factory _$$ChangeVendorStatusImplCopyWith(_$ChangeVendorStatusImpl value,
          $Res Function(_$ChangeVendorStatusImpl) then) =
      __$$ChangeVendorStatusImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int status});
}

/// @nodoc
class __$$ChangeVendorStatusImplCopyWithImpl<$Res>
    extends _$HomeBlocEventCopyWithImpl<$Res, _$ChangeVendorStatusImpl>
    implements _$$ChangeVendorStatusImplCopyWith<$Res> {
  __$$ChangeVendorStatusImplCopyWithImpl(_$ChangeVendorStatusImpl _value,
      $Res Function(_$ChangeVendorStatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
  }) {
    return _then(_$ChangeVendorStatusImpl(
      null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ChangeVendorStatusImpl implements ChangeVendorStatus {
  const _$ChangeVendorStatusImpl(this.status);

  @override
  final int status;

  @override
  String toString() {
    return 'HomeBlocEvent.changeVendorStatus(status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeVendorStatusImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeVendorStatusImplCopyWith<_$ChangeVendorStatusImpl> get copyWith =>
      __$$ChangeVendorStatusImplCopyWithImpl<_$ChangeVendorStatusImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadHomeData,
    required TResult Function(int index) updateReasonIndex,
    required TResult Function(int index) changeTabIndex,
    required TResult Function() started,
    required TResult Function(int status) changeVendorStatus,
  }) {
    return changeVendorStatus(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadHomeData,
    TResult? Function(int index)? updateReasonIndex,
    TResult? Function(int index)? changeTabIndex,
    TResult? Function()? started,
    TResult? Function(int status)? changeVendorStatus,
  }) {
    return changeVendorStatus?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadHomeData,
    TResult Function(int index)? updateReasonIndex,
    TResult Function(int index)? changeTabIndex,
    TResult Function()? started,
    TResult Function(int status)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (changeVendorStatus != null) {
      return changeVendorStatus(status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadHomeData value) loadHomeData,
    required TResult Function(UpdateReasonIndex value) updateReasonIndex,
    required TResult Function(ChangeTabIndex value) changeTabIndex,
    required TResult Function(_Started value) started,
    required TResult Function(ChangeVendorStatus value) changeVendorStatus,
  }) {
    return changeVendorStatus(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadHomeData value)? loadHomeData,
    TResult? Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult? Function(ChangeTabIndex value)? changeTabIndex,
    TResult? Function(_Started value)? started,
    TResult? Function(ChangeVendorStatus value)? changeVendorStatus,
  }) {
    return changeVendorStatus?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadHomeData value)? loadHomeData,
    TResult Function(UpdateReasonIndex value)? updateReasonIndex,
    TResult Function(ChangeTabIndex value)? changeTabIndex,
    TResult Function(_Started value)? started,
    TResult Function(ChangeVendorStatus value)? changeVendorStatus,
    required TResult orElse(),
  }) {
    if (changeVendorStatus != null) {
      return changeVendorStatus(this);
    }
    return orElse();
  }
}

abstract class ChangeVendorStatus implements HomeBlocEvent {
  const factory ChangeVendorStatus(final int status) = _$ChangeVendorStatusImpl;

  int get status;

  /// Create a copy of HomeBlocEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeVendorStatusImplCopyWith<_$ChangeVendorStatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$HomeBlocState {
  bool get loading => throw _privateConstructorUsedError;
  int get tabIndex => throw _privateConstructorUsedError;
  int get reason => throw _privateConstructorUsedError;
  bool get vendorActive => throw _privateConstructorUsedError;
  List<String> get notifications => throw _privateConstructorUsedError;
  List<MyOrdersModel> get pendingOrders => throw _privateConstructorUsedError;
  List<MyOrdersModel> get progressOrders => throw _privateConstructorUsedError;
  List<MyOrdersModel> get completedOrders => throw _privateConstructorUsedError;

  /// Create a copy of HomeBlocState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeBlocStateCopyWith<HomeBlocState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeBlocStateCopyWith<$Res> {
  factory $HomeBlocStateCopyWith(
          HomeBlocState value, $Res Function(HomeBlocState) then) =
      _$HomeBlocStateCopyWithImpl<$Res, HomeBlocState>;
  @useResult
  $Res call(
      {bool loading,
      int tabIndex,
      int reason,
      bool vendorActive,
      List<String> notifications,
      List<MyOrdersModel> pendingOrders,
      List<MyOrdersModel> progressOrders,
      List<MyOrdersModel> completedOrders});
}

/// @nodoc
class _$HomeBlocStateCopyWithImpl<$Res, $Val extends HomeBlocState>
    implements $HomeBlocStateCopyWith<$Res> {
  _$HomeBlocStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeBlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? tabIndex = null,
    Object? reason = null,
    Object? vendorActive = null,
    Object? notifications = null,
    Object? pendingOrders = null,
    Object? progressOrders = null,
    Object? completedOrders = null,
  }) {
    return _then(_value.copyWith(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      tabIndex: null == tabIndex
          ? _value.tabIndex
          : tabIndex // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as int,
      vendorActive: null == vendorActive
          ? _value.vendorActive
          : vendorActive // ignore: cast_nullable_to_non_nullable
              as bool,
      notifications: null == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<String>,
      pendingOrders: null == pendingOrders
          ? _value.pendingOrders
          : pendingOrders // ignore: cast_nullable_to_non_nullable
              as List<MyOrdersModel>,
      progressOrders: null == progressOrders
          ? _value.progressOrders
          : progressOrders // ignore: cast_nullable_to_non_nullable
              as List<MyOrdersModel>,
      completedOrders: null == completedOrders
          ? _value.completedOrders
          : completedOrders // ignore: cast_nullable_to_non_nullable
              as List<MyOrdersModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HomeBlocStateImplCopyWith<$Res>
    implements $HomeBlocStateCopyWith<$Res> {
  factory _$$HomeBlocStateImplCopyWith(
          _$HomeBlocStateImpl value, $Res Function(_$HomeBlocStateImpl) then) =
      __$$HomeBlocStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool loading,
      int tabIndex,
      int reason,
      bool vendorActive,
      List<String> notifications,
      List<MyOrdersModel> pendingOrders,
      List<MyOrdersModel> progressOrders,
      List<MyOrdersModel> completedOrders});
}

/// @nodoc
class __$$HomeBlocStateImplCopyWithImpl<$Res>
    extends _$HomeBlocStateCopyWithImpl<$Res, _$HomeBlocStateImpl>
    implements _$$HomeBlocStateImplCopyWith<$Res> {
  __$$HomeBlocStateImplCopyWithImpl(
      _$HomeBlocStateImpl _value, $Res Function(_$HomeBlocStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeBlocState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loading = null,
    Object? tabIndex = null,
    Object? reason = null,
    Object? vendorActive = null,
    Object? notifications = null,
    Object? pendingOrders = null,
    Object? progressOrders = null,
    Object? completedOrders = null,
  }) {
    return _then(_$HomeBlocStateImpl(
      loading: null == loading
          ? _value.loading
          : loading // ignore: cast_nullable_to_non_nullable
              as bool,
      tabIndex: null == tabIndex
          ? _value.tabIndex
          : tabIndex // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as int,
      vendorActive: null == vendorActive
          ? _value.vendorActive
          : vendorActive // ignore: cast_nullable_to_non_nullable
              as bool,
      notifications: null == notifications
          ? _value._notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<String>,
      pendingOrders: null == pendingOrders
          ? _value._pendingOrders
          : pendingOrders // ignore: cast_nullable_to_non_nullable
              as List<MyOrdersModel>,
      progressOrders: null == progressOrders
          ? _value._progressOrders
          : progressOrders // ignore: cast_nullable_to_non_nullable
              as List<MyOrdersModel>,
      completedOrders: null == completedOrders
          ? _value._completedOrders
          : completedOrders // ignore: cast_nullable_to_non_nullable
              as List<MyOrdersModel>,
    ));
  }
}

/// @nodoc

class _$HomeBlocStateImpl implements _HomeBlocState {
  const _$HomeBlocStateImpl(
      {required this.loading,
      required this.tabIndex,
      required this.reason,
      required this.vendorActive,
      required final List<String> notifications,
      required final List<MyOrdersModel> pendingOrders,
      required final List<MyOrdersModel> progressOrders,
      required final List<MyOrdersModel> completedOrders})
      : _notifications = notifications,
        _pendingOrders = pendingOrders,
        _progressOrders = progressOrders,
        _completedOrders = completedOrders;

  @override
  final bool loading;
  @override
  final int tabIndex;
  @override
  final int reason;
  @override
  final bool vendorActive;
  final List<String> _notifications;
  @override
  List<String> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
  }

  final List<MyOrdersModel> _pendingOrders;
  @override
  List<MyOrdersModel> get pendingOrders {
    if (_pendingOrders is EqualUnmodifiableListView) return _pendingOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pendingOrders);
  }

  final List<MyOrdersModel> _progressOrders;
  @override
  List<MyOrdersModel> get progressOrders {
    if (_progressOrders is EqualUnmodifiableListView) return _progressOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_progressOrders);
  }

  final List<MyOrdersModel> _completedOrders;
  @override
  List<MyOrdersModel> get completedOrders {
    if (_completedOrders is EqualUnmodifiableListView) return _completedOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completedOrders);
  }

  @override
  String toString() {
    return 'HomeBlocState(loading: $loading, tabIndex: $tabIndex, reason: $reason, vendorActive: $vendorActive, notifications: $notifications, pendingOrders: $pendingOrders, progressOrders: $progressOrders, completedOrders: $completedOrders)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeBlocStateImpl &&
            (identical(other.loading, loading) || other.loading == loading) &&
            (identical(other.tabIndex, tabIndex) ||
                other.tabIndex == tabIndex) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.vendorActive, vendorActive) ||
                other.vendorActive == vendorActive) &&
            const DeepCollectionEquality()
                .equals(other._notifications, _notifications) &&
            const DeepCollectionEquality()
                .equals(other._pendingOrders, _pendingOrders) &&
            const DeepCollectionEquality()
                .equals(other._progressOrders, _progressOrders) &&
            const DeepCollectionEquality()
                .equals(other._completedOrders, _completedOrders));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      loading,
      tabIndex,
      reason,
      vendorActive,
      const DeepCollectionEquality().hash(_notifications),
      const DeepCollectionEquality().hash(_pendingOrders),
      const DeepCollectionEquality().hash(_progressOrders),
      const DeepCollectionEquality().hash(_completedOrders));

  /// Create a copy of HomeBlocState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeBlocStateImplCopyWith<_$HomeBlocStateImpl> get copyWith =>
      __$$HomeBlocStateImplCopyWithImpl<_$HomeBlocStateImpl>(this, _$identity);
}

abstract class _HomeBlocState implements HomeBlocState {
  const factory _HomeBlocState(
          {required final bool loading,
          required final int tabIndex,
          required final int reason,
          required final bool vendorActive,
          required final List<String> notifications,
          required final List<MyOrdersModel> pendingOrders,
          required final List<MyOrdersModel> progressOrders,
          required final List<MyOrdersModel> completedOrders}) =
      _$HomeBlocStateImpl;

  @override
  bool get loading;
  @override
  int get tabIndex;
  @override
  int get reason;
  @override
  bool get vendorActive;
  @override
  List<String> get notifications;
  @override
  List<MyOrdersModel> get pendingOrders;
  @override
  List<MyOrdersModel> get progressOrders;
  @override
  List<MyOrdersModel> get completedOrders;

  /// Create a copy of HomeBlocState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeBlocStateImplCopyWith<_$HomeBlocStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
