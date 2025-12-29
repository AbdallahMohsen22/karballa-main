// ignore_for_file: use_setters_to_change_properties

import 'user_data_model.dart';

/// A utility class for managing a static instance of [UserData].
///
/// Provides methods for serializing and deserializing [UserData] objects,
/// as well as a getter and setter for accessing and modifying the static instance.
///
/// ## Usage
///
/// To deserialize a [UserData] object from JSON, use [fromJson].
/// To serialize the current [UserData] instance to JSON, use [toJson].
/// To access the current [UserData] instance, use [instance].
/// To manually set the [UserData] instance, use [setInstance].
///
/// ## Methods
///
/// * [fromJson] - Deserializes a [UserData] object from a JSON map.
/// * [toJson] - Serializes the current [UserData] instance to a JSON map.
/// * [instance] - Returns the current [UserData] instance.
/// * [setInstance] - Manually sets the [UserData] instance.

class UserDataUtils {
  // A static instance of UserData
  static UserData? _instance;

  // Getter to access the static instance
  static UserData? get instance => _instance;

  // Method to deserialize from JSON and store the result in the static instance
  static void fromJson(Map<String, dynamic> json) {
    _instance = UserData.fromJson(json);
  }

  // Method to serialize the static instance to JSON
  static Map<String, dynamic>? toJson() {
    return _instance?.toJson();
  }

  // Method to manually set the static instance
  static void setInstance(UserData instance) {
    _instance = instance;
  }
}
