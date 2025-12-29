// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_ad_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CreateAdStates {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateAdStatesCopyWith<$Res> {
  factory $CreateAdStatesCopyWith(
          CreateAdStates value, $Res Function(CreateAdStates) then) =
      _$CreateAdStatesCopyWithImpl<$Res, CreateAdStates>;
}

/// @nodoc
class _$CreateAdStatesCopyWithImpl<$Res, $Val extends CreateAdStates>
    implements $CreateAdStatesCopyWith<$Res> {
  _$CreateAdStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$CreateAdStatesCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'CreateAdStates.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements CreateAdStates {
  const factory _Initial() = _$InitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$CreateAdStatesCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'CreateAdStates.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading implements CreateAdStates {
  const factory Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({CreateAdEntity createAd});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$CreateAdStatesCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createAd = null,
  }) {
    return _then(_$SuccessImpl(
      null == createAd
          ? _value.createAd
          : createAd // ignore: cast_nullable_to_non_nullable
              as CreateAdEntity,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements Success {
  const _$SuccessImpl(this.createAd);

  @override
  final CreateAdEntity createAd;

  @override
  String toString() {
    return 'CreateAdStates.success(createAd: $createAd)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.createAd, createAd) ||
                other.createAd == createAd));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createAd);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      __$$SuccessImplCopyWithImpl<_$SuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) {
    return success(createAd);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) {
    return success?.call(createAd);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(createAd);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class Success implements CreateAdStates {
  const factory Success(final CreateAdEntity createAd) = _$SuccessImpl;

  CreateAdEntity get createAd;

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Failure failure});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$CreateAdStatesCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? failure = null,
  }) {
    return _then(_$ErrorImpl(
      null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements Error {
  const _$ErrorImpl(this.failure);

  @override
  final Failure failure;

  @override
  String toString() {
    return 'CreateAdStates.error(failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) {
    return error(failure);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) {
    return error?.call(failure);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(failure);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class Error implements CreateAdStates {
  const factory Error(final Failure failure) = _$ErrorImpl;

  Failure get failure;

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LocationLoadingImplCopyWith<$Res> {
  factory _$$LocationLoadingImplCopyWith(_$LocationLoadingImpl value,
          $Res Function(_$LocationLoadingImpl) then) =
      __$$LocationLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LocationLoadingImplCopyWithImpl<$Res>
    extends _$CreateAdStatesCopyWithImpl<$Res, _$LocationLoadingImpl>
    implements _$$LocationLoadingImplCopyWith<$Res> {
  __$$LocationLoadingImplCopyWithImpl(
      _$LocationLoadingImpl _value, $Res Function(_$LocationLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LocationLoadingImpl implements LocationLoading {
  const _$LocationLoadingImpl();

  @override
  String toString() {
    return 'CreateAdStates.locationLoading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LocationLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) {
    return locationLoading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) {
    return locationLoading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) {
    if (locationLoading != null) {
      return locationLoading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) {
    return locationLoading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) {
    return locationLoading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) {
    if (locationLoading != null) {
      return locationLoading(this);
    }
    return orElse();
  }
}

abstract class LocationLoading implements CreateAdStates {
  const factory LocationLoading() = _$LocationLoadingImpl;
}

/// @nodoc
abstract class _$$LocationLoadedImplCopyWith<$Res> {
  factory _$$LocationLoadedImplCopyWith(_$LocationLoadedImpl value,
          $Res Function(_$LocationLoadedImpl) then) =
      __$$LocationLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({LatLng? currentLocation});
}

/// @nodoc
class __$$LocationLoadedImplCopyWithImpl<$Res>
    extends _$CreateAdStatesCopyWithImpl<$Res, _$LocationLoadedImpl>
    implements _$$LocationLoadedImplCopyWith<$Res> {
  __$$LocationLoadedImplCopyWithImpl(
      _$LocationLoadedImpl _value, $Res Function(_$LocationLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentLocation = freezed,
  }) {
    return _then(_$LocationLoadedImpl(
      currentLocation: freezed == currentLocation
          ? _value.currentLocation
          : currentLocation // ignore: cast_nullable_to_non_nullable
              as LatLng?,
    ));
  }
}

/// @nodoc

class _$LocationLoadedImpl implements LocationLoaded {
  const _$LocationLoadedImpl({this.currentLocation});

  @override
  final LatLng? currentLocation;

  @override
  String toString() {
    return 'CreateAdStates.locationLoaded(currentLocation: $currentLocation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationLoadedImpl &&
            (identical(other.currentLocation, currentLocation) ||
                other.currentLocation == currentLocation));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentLocation);

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationLoadedImplCopyWith<_$LocationLoadedImpl> get copyWith =>
      __$$LocationLoadedImplCopyWithImpl<_$LocationLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(CreateAdEntity createAd) success,
    required TResult Function(Failure failure) error,
    required TResult Function() locationLoading,
    required TResult Function(LatLng? currentLocation) locationLoaded,
  }) {
    return locationLoaded(currentLocation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(CreateAdEntity createAd)? success,
    TResult? Function(Failure failure)? error,
    TResult? Function()? locationLoading,
    TResult? Function(LatLng? currentLocation)? locationLoaded,
  }) {
    return locationLoaded?.call(currentLocation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(CreateAdEntity createAd)? success,
    TResult Function(Failure failure)? error,
    TResult Function()? locationLoading,
    TResult Function(LatLng? currentLocation)? locationLoaded,
    required TResult orElse(),
  }) {
    if (locationLoaded != null) {
      return locationLoaded(currentLocation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(Error value) error,
    required TResult Function(LocationLoading value) locationLoading,
    required TResult Function(LocationLoaded value) locationLoaded,
  }) {
    return locationLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(Error value)? error,
    TResult? Function(LocationLoading value)? locationLoading,
    TResult? Function(LocationLoaded value)? locationLoaded,
  }) {
    return locationLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(Error value)? error,
    TResult Function(LocationLoading value)? locationLoading,
    TResult Function(LocationLoaded value)? locationLoaded,
    required TResult orElse(),
  }) {
    if (locationLoaded != null) {
      return locationLoaded(this);
    }
    return orElse();
  }
}

abstract class LocationLoaded implements CreateAdStates {
  const factory LocationLoaded({final LatLng? currentLocation}) =
      _$LocationLoadedImpl;

  LatLng? get currentLocation;

  /// Create a copy of CreateAdStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationLoadedImplCopyWith<_$LocationLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
