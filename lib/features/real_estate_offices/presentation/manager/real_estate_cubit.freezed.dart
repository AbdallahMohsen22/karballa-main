// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'real_estate_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RealEstateStates {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)
        success,
    required TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)
        unitSuccess,
    required TResult Function(Failure failure) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)?
        success,
    TResult? Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult? Function(Failure failure)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(RealEstateOfficesEntity realEstateOffices, int currentPage,
            bool hasReachedMax)?
        success,
    TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(UnitSuccess value) unitSuccess,
    required TResult Function(Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(UnitSuccess value)? unitSuccess,
    TResult? Function(Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(UnitSuccess value)? unitSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RealEstateStatesCopyWith<$Res> {
  factory $RealEstateStatesCopyWith(
          RealEstateStates value, $Res Function(RealEstateStates) then) =
      _$RealEstateStatesCopyWithImpl<$Res, RealEstateStates>;
}

/// @nodoc
class _$RealEstateStatesCopyWithImpl<$Res, $Val extends RealEstateStates>
    implements $RealEstateStatesCopyWith<$Res> {
  _$RealEstateStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RealEstateStates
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
    extends _$RealEstateStatesCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'RealEstateStates.initial()';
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
    required TResult Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)
        success,
    required TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)
        unitSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)?
        success,
    TResult? Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(RealEstateOfficesEntity realEstateOffices, int currentPage,
            bool hasReachedMax)?
        success,
    TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult Function(Failure failure)? error,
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
    required TResult Function(UnitSuccess value) unitSuccess,
    required TResult Function(Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(UnitSuccess value)? unitSuccess,
    TResult? Function(Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(UnitSuccess value)? unitSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements RealEstateStates {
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
    extends _$RealEstateStatesCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'RealEstateStates.loading()';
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
    required TResult Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)
        success,
    required TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)
        unitSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)?
        success,
    TResult? Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(RealEstateOfficesEntity realEstateOffices, int currentPage,
            bool hasReachedMax)?
        success,
    TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult Function(Failure failure)? error,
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
    required TResult Function(UnitSuccess value) unitSuccess,
    required TResult Function(Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(UnitSuccess value)? unitSuccess,
    TResult? Function(Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(UnitSuccess value)? unitSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading implements RealEstateStates {
  const factory Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$SuccessImplCopyWith<$Res> {
  factory _$$SuccessImplCopyWith(
          _$SuccessImpl value, $Res Function(_$SuccessImpl) then) =
      __$$SuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {RealEstateOfficesEntity realEstateOffices,
      int currentPage,
      bool hasReachedMax});
}

/// @nodoc
class __$$SuccessImplCopyWithImpl<$Res>
    extends _$RealEstateStatesCopyWithImpl<$Res, _$SuccessImpl>
    implements _$$SuccessImplCopyWith<$Res> {
  __$$SuccessImplCopyWithImpl(
      _$SuccessImpl _value, $Res Function(_$SuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? realEstateOffices = null,
    Object? currentPage = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_$SuccessImpl(
      null == realEstateOffices
          ? _value.realEstateOffices
          : realEstateOffices // ignore: cast_nullable_to_non_nullable
              as RealEstateOfficesEntity,
      null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      null == hasReachedMax
          ? _value.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SuccessImpl implements Success {
  const _$SuccessImpl(
      this.realEstateOffices, this.currentPage, this.hasReachedMax);

  @override
  final RealEstateOfficesEntity realEstateOffices;
  @override
  final int currentPage;
  @override
  final bool hasReachedMax;

  @override
  String toString() {
    return 'RealEstateStates.success(realEstateOffices: $realEstateOffices, currentPage: $currentPage, hasReachedMax: $hasReachedMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SuccessImpl &&
            (identical(other.realEstateOffices, realEstateOffices) ||
                other.realEstateOffices == realEstateOffices) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, realEstateOffices, currentPage, hasReachedMax);

  /// Create a copy of RealEstateStates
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
    required TResult Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)
        success,
    required TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)
        unitSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return success(realEstateOffices, currentPage, hasReachedMax);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)?
        success,
    TResult? Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return success?.call(realEstateOffices, currentPage, hasReachedMax);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(RealEstateOfficesEntity realEstateOffices, int currentPage,
            bool hasReachedMax)?
        success,
    TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(realEstateOffices, currentPage, hasReachedMax);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(UnitSuccess value) unitSuccess,
    required TResult Function(Error value) error,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(UnitSuccess value)? unitSuccess,
    TResult? Function(Error value)? error,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(UnitSuccess value)? unitSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class Success implements RealEstateStates {
  const factory Success(final RealEstateOfficesEntity realEstateOffices,
      final int currentPage, final bool hasReachedMax) = _$SuccessImpl;

  RealEstateOfficesEntity get realEstateOffices;
  int get currentPage;
  bool get hasReachedMax;

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SuccessImplCopyWith<_$SuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnitSuccessImplCopyWith<$Res> {
  factory _$$UnitSuccessImplCopyWith(
          _$UnitSuccessImpl value, $Res Function(_$UnitSuccessImpl) then) =
      __$$UnitSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({UnitEntity unitEntity, int currentPage, bool hasReachedMax});
}

/// @nodoc
class __$$UnitSuccessImplCopyWithImpl<$Res>
    extends _$RealEstateStatesCopyWithImpl<$Res, _$UnitSuccessImpl>
    implements _$$UnitSuccessImplCopyWith<$Res> {
  __$$UnitSuccessImplCopyWithImpl(
      _$UnitSuccessImpl _value, $Res Function(_$UnitSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? unitEntity = null,
    Object? currentPage = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_$UnitSuccessImpl(
      null == unitEntity
          ? _value.unitEntity
          : unitEntity // ignore: cast_nullable_to_non_nullable
              as UnitEntity,
      null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      null == hasReachedMax
          ? _value.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$UnitSuccessImpl implements UnitSuccess {
  const _$UnitSuccessImpl(
      this.unitEntity, this.currentPage, this.hasReachedMax);

  @override
  final UnitEntity unitEntity;
  @override
  final int currentPage;
  @override
  final bool hasReachedMax;

  @override
  String toString() {
    return 'RealEstateStates.unitSuccess(unitEntity: $unitEntity, currentPage: $currentPage, hasReachedMax: $hasReachedMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnitSuccessImpl &&
            (identical(other.unitEntity, unitEntity) ||
                other.unitEntity == unitEntity) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, unitEntity, currentPage, hasReachedMax);

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnitSuccessImplCopyWith<_$UnitSuccessImpl> get copyWith =>
      __$$UnitSuccessImplCopyWithImpl<_$UnitSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)
        success,
    required TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)
        unitSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return unitSuccess(unitEntity, currentPage, hasReachedMax);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)?
        success,
    TResult? Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return unitSuccess?.call(unitEntity, currentPage, hasReachedMax);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(RealEstateOfficesEntity realEstateOffices, int currentPage,
            bool hasReachedMax)?
        success,
    TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (unitSuccess != null) {
      return unitSuccess(unitEntity, currentPage, hasReachedMax);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(Success value) success,
    required TResult Function(UnitSuccess value) unitSuccess,
    required TResult Function(Error value) error,
  }) {
    return unitSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(UnitSuccess value)? unitSuccess,
    TResult? Function(Error value)? error,
  }) {
    return unitSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(UnitSuccess value)? unitSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (unitSuccess != null) {
      return unitSuccess(this);
    }
    return orElse();
  }
}

abstract class UnitSuccess implements RealEstateStates {
  const factory UnitSuccess(final UnitEntity unitEntity, final int currentPage,
      final bool hasReachedMax) = _$UnitSuccessImpl;

  UnitEntity get unitEntity;
  int get currentPage;
  bool get hasReachedMax;

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnitSuccessImplCopyWith<_$UnitSuccessImpl> get copyWith =>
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
    extends _$RealEstateStatesCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of RealEstateStates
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
    return 'RealEstateStates.error(failure: $failure)';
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

  /// Create a copy of RealEstateStates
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
    required TResult Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)
        success,
    required TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)
        unitSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return error(failure);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(RealEstateOfficesEntity realEstateOffices,
            int currentPage, bool hasReachedMax)?
        success,
    TResult? Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return error?.call(failure);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(RealEstateOfficesEntity realEstateOffices, int currentPage,
            bool hasReachedMax)?
        success,
    TResult Function(
            UnitEntity unitEntity, int currentPage, bool hasReachedMax)?
        unitSuccess,
    TResult Function(Failure failure)? error,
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
    required TResult Function(UnitSuccess value) unitSuccess,
    required TResult Function(Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(Success value)? success,
    TResult? Function(UnitSuccess value)? unitSuccess,
    TResult? Function(Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(Success value)? success,
    TResult Function(UnitSuccess value)? unitSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class Error implements RealEstateStates {
  const factory Error(final Failure failure) = _$ErrorImpl;

  Failure get failure;

  /// Create a copy of RealEstateStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
