import 'package:freezed_annotation/freezed_annotation.dart';


part 'user_data_model.freezed.dart';

part 'user_data_model.g.dart';

/// Represents the data of a user.
///
/// This class is immutable and uses the Freezed library to generate boilerplate
/// code for immutable classes.
///
/// The [UserData] class has several properties with default values, such as
/// [id], [firstName], [lastName], [avatar], [phone],
/// [phone], [address], and [status]. The [@Default] annotation specifies
/// the default value for each property.
///
/// The class has two constructors:
///
/// - [UserData] is a factory constructor that creates a new instance with the
///   provided properties. The generated class `_UserData` implements this
///   constructor.
/// - [UserData.fromJson] is a factory constructor that creates a new instance
///   from a JSON map. The generated function `_$UserDataFromJson` implements this
///   constructor.
///
/// Example usage:
///
/// ```dart
/// final user = UserData(
///   id: 1,
///   name: 'John Doe',
///   email: 'john.doe@example.com',
///   phone: '1234567890',
/// );
///
/// final userJson = UserData.fromJson({
///   'id': 1,
///   'name': 'John Doe',
///   'email': 'john.doe@example.com',
///   'phone': '1234567890',
/// });
/// ```

@freezed
class UserData with _$UserData {
  const factory UserData({
    /// User unique identifier.
    @Default(001) num? id,

    /// User name.
    @JsonKey(name: "first_name") @Default("John") String? firstName,

    /// User last name.
    @JsonKey(name: "last_name") @Default("Doe") String? lastName,

    /// User avatar
    @Default("") String? avatar,

    /// User phone
    @Default("+000000000000") String? phone,

    /// User address
    @Default("") String address,

    /// User phone verification time
    @JsonKey(name: "phone_verified_at") @Default("") String? phoneVerifiedAt,

    /// User FCM Device token

    @JsonKey(name: "fcm_device_token") @Default("") String? fcmDeviceToken,

    /// User account status
    @Default(0) num? status,

    /// User access token to APIs
    @Default("") String? accessToken,
  }) = _UserData;

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}
