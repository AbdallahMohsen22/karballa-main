// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserData _$UserDataFromJson(Map<String, dynamic> json) {
  return _UserData.fromJson(json);
}

/// @nodoc
mixin _$UserData {
  /// User unique identifier.
  num? get id => throw _privateConstructorUsedError;

  /// User name.
  @JsonKey(name: "first_name")
  String? get firstName => throw _privateConstructorUsedError;

  /// User last name.
  @JsonKey(name: "last_name")
  String? get lastName => throw _privateConstructorUsedError;

  /// User avatar
  String? get avatar => throw _privateConstructorUsedError;

  /// User phone
  String? get phone => throw _privateConstructorUsedError;

  /// User address
  String get address => throw _privateConstructorUsedError;

  /// User phone verification time
  @JsonKey(name: "phone_verified_at")
  String? get phoneVerifiedAt => throw _privateConstructorUsedError;

  /// User FCM Device token
  @JsonKey(name: "fcm_device_token")
  String? get fcmDeviceToken => throw _privateConstructorUsedError;

  /// User account status
  num? get status => throw _privateConstructorUsedError;

  /// User access token to APIs
  String? get accessToken => throw _privateConstructorUsedError;

  /// Serializes this UserData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserDataCopyWith<UserData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserDataCopyWith<$Res> {
  factory $UserDataCopyWith(UserData value, $Res Function(UserData) then) =
      _$UserDataCopyWithImpl<$Res, UserData>;
  @useResult
  $Res call(
      {num? id,
      @JsonKey(name: "first_name") String? firstName,
      @JsonKey(name: "last_name") String? lastName,
      String? avatar,
      String? phone,
      String address,
      @JsonKey(name: "phone_verified_at") String? phoneVerifiedAt,
      @JsonKey(name: "fcm_device_token") String? fcmDeviceToken,
      num? status,
      String? accessToken});
}

/// @nodoc
class _$UserDataCopyWithImpl<$Res, $Val extends UserData>
    implements $UserDataCopyWith<$Res> {
  _$UserDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? avatar = freezed,
    Object? phone = freezed,
    Object? address = null,
    Object? phoneVerifiedAt = freezed,
    Object? fcmDeviceToken = freezed,
    Object? status = freezed,
    Object? accessToken = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as num?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phoneVerifiedAt: freezed == phoneVerifiedAt
          ? _value.phoneVerifiedAt
          : phoneVerifiedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      fcmDeviceToken: freezed == fcmDeviceToken
          ? _value.fcmDeviceToken
          : fcmDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as num?,
      accessToken: freezed == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserDataImplCopyWith<$Res>
    implements $UserDataCopyWith<$Res> {
  factory _$$UserDataImplCopyWith(
          _$UserDataImpl value, $Res Function(_$UserDataImpl) then) =
      __$$UserDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {num? id,
      @JsonKey(name: "first_name") String? firstName,
      @JsonKey(name: "last_name") String? lastName,
      String? avatar,
      String? phone,
      String address,
      @JsonKey(name: "phone_verified_at") String? phoneVerifiedAt,
      @JsonKey(name: "fcm_device_token") String? fcmDeviceToken,
      num? status,
      String? accessToken});
}

/// @nodoc
class __$$UserDataImplCopyWithImpl<$Res>
    extends _$UserDataCopyWithImpl<$Res, _$UserDataImpl>
    implements _$$UserDataImplCopyWith<$Res> {
  __$$UserDataImplCopyWithImpl(
      _$UserDataImpl _value, $Res Function(_$UserDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? avatar = freezed,
    Object? phone = freezed,
    Object? address = null,
    Object? phoneVerifiedAt = freezed,
    Object? fcmDeviceToken = freezed,
    Object? status = freezed,
    Object? accessToken = freezed,
  }) {
    return _then(_$UserDataImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as num?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      phoneVerifiedAt: freezed == phoneVerifiedAt
          ? _value.phoneVerifiedAt
          : phoneVerifiedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      fcmDeviceToken: freezed == fcmDeviceToken
          ? _value.fcmDeviceToken
          : fcmDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as num?,
      accessToken: freezed == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserDataImpl implements _UserData {
  const _$UserDataImpl(
      {this.id = 001,
      @JsonKey(name: "first_name") this.firstName = "John",
      @JsonKey(name: "last_name") this.lastName = "Doe",
      this.avatar = "",
      this.phone = "+000000000000",
      this.address = "",
      @JsonKey(name: "phone_verified_at") this.phoneVerifiedAt = "",
      @JsonKey(name: "fcm_device_token") this.fcmDeviceToken = "",
      this.status = 0,
      this.accessToken = ""});

  factory _$UserDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserDataImplFromJson(json);

  /// User unique identifier.
  @override
  @JsonKey()
  final num? id;

  /// User name.
  @override
  @JsonKey(name: "first_name")
  final String? firstName;

  /// User last name.
  @override
  @JsonKey(name: "last_name")
  final String? lastName;

  /// User avatar
  @override
  @JsonKey()
  final String? avatar;

  /// User phone
  @override
  @JsonKey()
  final String? phone;

  /// User address
  @override
  @JsonKey()
  final String address;

  /// User phone verification time
  @override
  @JsonKey(name: "phone_verified_at")
  final String? phoneVerifiedAt;

  /// User FCM Device token
  @override
  @JsonKey(name: "fcm_device_token")
  final String? fcmDeviceToken;

  /// User account status
  @override
  @JsonKey()
  final num? status;

  /// User access token to APIs
  @override
  @JsonKey()
  final String? accessToken;

  @override
  String toString() {
    return 'UserData(id: $id, firstName: $firstName, lastName: $lastName, avatar: $avatar, phone: $phone, address: $address, phoneVerifiedAt: $phoneVerifiedAt, fcmDeviceToken: $fcmDeviceToken, status: $status, accessToken: $accessToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDataImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phoneVerifiedAt, phoneVerifiedAt) ||
                other.phoneVerifiedAt == phoneVerifiedAt) &&
            (identical(other.fcmDeviceToken, fcmDeviceToken) ||
                other.fcmDeviceToken == fcmDeviceToken) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, firstName, lastName, avatar,
      phone, address, phoneVerifiedAt, fcmDeviceToken, status, accessToken);

  /// Create a copy of UserData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDataImplCopyWith<_$UserDataImpl> get copyWith =>
      __$$UserDataImplCopyWithImpl<_$UserDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserDataImplToJson(
      this,
    );
  }
}

abstract class _UserData implements UserData {
  const factory _UserData(
      {final num? id,
      @JsonKey(name: "first_name") final String? firstName,
      @JsonKey(name: "last_name") final String? lastName,
      final String? avatar,
      final String? phone,
      final String address,
      @JsonKey(name: "phone_verified_at") final String? phoneVerifiedAt,
      @JsonKey(name: "fcm_device_token") final String? fcmDeviceToken,
      final num? status,
      final String? accessToken}) = _$UserDataImpl;

  factory _UserData.fromJson(Map<String, dynamic> json) =
      _$UserDataImpl.fromJson;

  /// User unique identifier.
  @override
  num? get id;

  /// User name.
  @override
  @JsonKey(name: "first_name")
  String? get firstName;

  /// User last name.
  @override
  @JsonKey(name: "last_name")
  String? get lastName;

  /// User avatar
  @override
  String? get avatar;

  /// User phone
  @override
  String? get phone;

  /// User address
  @override
  String get address;

  /// User phone verification time
  @override
  @JsonKey(name: "phone_verified_at")
  String? get phoneVerifiedAt;

  /// User FCM Device token
  @override
  @JsonKey(name: "fcm_device_token")
  String? get fcmDeviceToken;

  /// User account status
  @override
  num? get status;

  /// User access token to APIs
  @override
  String? get accessToken;

  /// Create a copy of UserData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserDataImplCopyWith<_$UserDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
