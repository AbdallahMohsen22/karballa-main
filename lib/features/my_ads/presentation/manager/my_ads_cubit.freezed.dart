// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_ads_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MyAdsStates {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MyAdsStatesCopyWith<$Res> {
  factory $MyAdsStatesCopyWith(
          MyAdsStates value, $Res Function(MyAdsStates) then) =
      _$MyAdsStatesCopyWithImpl<$Res, MyAdsStates>;
}

/// @nodoc
class _$MyAdsStatesCopyWithImpl<$Res, $Val extends MyAdsStates>
    implements $MyAdsStatesCopyWith<$Res> {
  _$MyAdsStatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MyAdsStates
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
    extends _$MyAdsStatesCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl();

  @override
  String toString() {
    return 'MyAdsStates.initial()';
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
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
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
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements MyAdsStates {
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
    extends _$MyAdsStatesCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'MyAdsStates.loading()';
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
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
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
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading implements MyAdsStates {
  const factory Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$GetSuccessImplCopyWith<$Res> {
  factory _$$GetSuccessImplCopyWith(
          _$GetSuccessImpl value, $Res Function(_$GetSuccessImpl) then) =
      __$$GetSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({MyAdsEntity myAds});
}

/// @nodoc
class __$$GetSuccessImplCopyWithImpl<$Res>
    extends _$MyAdsStatesCopyWithImpl<$Res, _$GetSuccessImpl>
    implements _$$GetSuccessImplCopyWith<$Res> {
  __$$GetSuccessImplCopyWithImpl(
      _$GetSuccessImpl _value, $Res Function(_$GetSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? myAds = null,
  }) {
    return _then(_$GetSuccessImpl(
      null == myAds
          ? _value.myAds
          : myAds // ignore: cast_nullable_to_non_nullable
              as MyAdsEntity,
    ));
  }
}

/// @nodoc

class _$GetSuccessImpl implements GetSuccess {
  const _$GetSuccessImpl(this.myAds);

  @override
  final MyAdsEntity myAds;

  @override
  String toString() {
    return 'MyAdsStates.getSuccess(myAds: $myAds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetSuccessImpl &&
            (identical(other.myAds, myAds) || other.myAds == myAds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, myAds);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetSuccessImplCopyWith<_$GetSuccessImpl> get copyWith =>
      __$$GetSuccessImplCopyWithImpl<_$GetSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return getSuccess(myAds);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return getSuccess?.call(myAds);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (getSuccess != null) {
      return getSuccess(myAds);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) {
    return getSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) {
    return getSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (getSuccess != null) {
      return getSuccess(this);
    }
    return orElse();
  }
}

abstract class GetSuccess implements MyAdsStates {
  const factory GetSuccess(final MyAdsEntity myAds) = _$GetSuccessImpl;

  MyAdsEntity get myAds;

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetSuccessImplCopyWith<_$GetSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StatusSuccessImplCopyWith<$Res> {
  factory _$$StatusSuccessImplCopyWith(
          _$StatusSuccessImpl value, $Res Function(_$StatusSuccessImpl) then) =
      __$$StatusSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({StatusEntity status});
}

/// @nodoc
class __$$StatusSuccessImplCopyWithImpl<$Res>
    extends _$MyAdsStatesCopyWithImpl<$Res, _$StatusSuccessImpl>
    implements _$$StatusSuccessImplCopyWith<$Res> {
  __$$StatusSuccessImplCopyWithImpl(
      _$StatusSuccessImpl _value, $Res Function(_$StatusSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
  }) {
    return _then(_$StatusSuccessImpl(
      null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as StatusEntity,
    ));
  }
}

/// @nodoc

class _$StatusSuccessImpl implements StatusSuccess {
  const _$StatusSuccessImpl(this.status);

  @override
  final StatusEntity status;

  @override
  String toString() {
    return 'MyAdsStates.changeStatusSuccess(status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatusSuccessImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatusSuccessImplCopyWith<_$StatusSuccessImpl> get copyWith =>
      __$$StatusSuccessImplCopyWithImpl<_$StatusSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return changeStatusSuccess(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return changeStatusSuccess?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (changeStatusSuccess != null) {
      return changeStatusSuccess(status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) {
    return changeStatusSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) {
    return changeStatusSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (changeStatusSuccess != null) {
      return changeStatusSuccess(this);
    }
    return orElse();
  }
}

abstract class StatusSuccess implements MyAdsStates {
  const factory StatusSuccess(final StatusEntity status) = _$StatusSuccessImpl;

  StatusEntity get status;

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatusSuccessImplCopyWith<_$StatusSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DeleteSuccessImplCopyWith<$Res> {
  factory _$$DeleteSuccessImplCopyWith(
          _$DeleteSuccessImpl value, $Res Function(_$DeleteSuccessImpl) then) =
      __$$DeleteSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DeleteMyAdEntity myAds});
}

/// @nodoc
class __$$DeleteSuccessImplCopyWithImpl<$Res>
    extends _$MyAdsStatesCopyWithImpl<$Res, _$DeleteSuccessImpl>
    implements _$$DeleteSuccessImplCopyWith<$Res> {
  __$$DeleteSuccessImplCopyWithImpl(
      _$DeleteSuccessImpl _value, $Res Function(_$DeleteSuccessImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? myAds = null,
  }) {
    return _then(_$DeleteSuccessImpl(
      null == myAds
          ? _value.myAds
          : myAds // ignore: cast_nullable_to_non_nullable
              as DeleteMyAdEntity,
    ));
  }
}

/// @nodoc

class _$DeleteSuccessImpl implements DeleteSuccess {
  const _$DeleteSuccessImpl(this.myAds);

  @override
  final DeleteMyAdEntity myAds;

  @override
  String toString() {
    return 'MyAdsStates.deleteSuccess(myAds: $myAds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeleteSuccessImpl &&
            (identical(other.myAds, myAds) || other.myAds == myAds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, myAds);

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeleteSuccessImplCopyWith<_$DeleteSuccessImpl> get copyWith =>
      __$$DeleteSuccessImplCopyWithImpl<_$DeleteSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return deleteSuccess(myAds);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return deleteSuccess?.call(myAds);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    if (deleteSuccess != null) {
      return deleteSuccess(myAds);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) {
    return deleteSuccess(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) {
    return deleteSuccess?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (deleteSuccess != null) {
      return deleteSuccess(this);
    }
    return orElse();
  }
}

abstract class DeleteSuccess implements MyAdsStates {
  const factory DeleteSuccess(final DeleteMyAdEntity myAds) =
      _$DeleteSuccessImpl;

  DeleteMyAdEntity get myAds;

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeleteSuccessImplCopyWith<_$DeleteSuccessImpl> get copyWith =>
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
    extends _$MyAdsStatesCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of MyAdsStates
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
    return 'MyAdsStates.error(failure: $failure)';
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

  /// Create a copy of MyAdsStates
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
    required TResult Function(MyAdsEntity myAds) getSuccess,
    required TResult Function(StatusEntity status) changeStatusSuccess,
    required TResult Function(DeleteMyAdEntity myAds) deleteSuccess,
    required TResult Function(Failure failure) error,
  }) {
    return error(failure);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(MyAdsEntity myAds)? getSuccess,
    TResult? Function(StatusEntity status)? changeStatusSuccess,
    TResult? Function(DeleteMyAdEntity myAds)? deleteSuccess,
    TResult? Function(Failure failure)? error,
  }) {
    return error?.call(failure);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(MyAdsEntity myAds)? getSuccess,
    TResult Function(StatusEntity status)? changeStatusSuccess,
    TResult Function(DeleteMyAdEntity myAds)? deleteSuccess,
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
    required TResult Function(GetSuccess value) getSuccess,
    required TResult Function(StatusSuccess value) changeStatusSuccess,
    required TResult Function(DeleteSuccess value) deleteSuccess,
    required TResult Function(Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(GetSuccess value)? getSuccess,
    TResult? Function(StatusSuccess value)? changeStatusSuccess,
    TResult? Function(DeleteSuccess value)? deleteSuccess,
    TResult? Function(Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(GetSuccess value)? getSuccess,
    TResult Function(StatusSuccess value)? changeStatusSuccess,
    TResult Function(DeleteSuccess value)? deleteSuccess,
    TResult Function(Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class Error implements MyAdsStates {
  const factory Error(final Failure failure) = _$ErrorImpl;

  Failure get failure;

  /// Create a copy of MyAdsStates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
