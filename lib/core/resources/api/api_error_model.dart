// ignore_for_file: avoid_dynamic_calls

import 'package:json_annotation/json_annotation.dart';

import '../../../generated/l10n.dart';


part 'api_error_model.g.dart';

/// Represents an API error model, containing information about an error that occurred during an API request.
@JsonSerializable()
class ApiErrorModel {
  /// The status code of the API error.
  final num? statusCode;

  /// A human-readable error message.
  final String? message;

  /// A map of error details, where each key is an error code and each value is a list of error messages.
  final Map<String, dynamic>? errors;

  /// Initializes an `ApiErrorModel` object with optional `statusCode`, `message`, and `errors` properties.
  ApiErrorModel({
    this.statusCode,
    this.message,
    this.errors,
  });

  /// Creates an `ApiErrorModel` object from a JSON map.
  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  /// Converts an `ApiErrorModel` object to a JSON map.
  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);

  /// Returns a string containing all error messages separated by commas.
  /// If `errors` is null or empty, returns the `message` property or a default unknown error message.
  String getAllErrorMessages() {
    if (errors == null || errors is List && (errors as List).isEmpty) {
      return message ?? S.current.ErrorHandler_unknownErrorOccurred;
    }

    if (errors is Map<String, dynamic>) {
      final errorMessage = (errors as Map<String, dynamic>).entries.map(
        (entry) {
          final value = entry.value;
          return "${value.join(',')}"; // Join error messages with commas
        },
      ).join('\n'); // Join error messages with newlines
      return errorMessage;
    } else if (errors is List) {
      return (errors as List).join('\n'); // Join error messages with newlines
    }

    return message ?? S.current.ErrorHandler_unknownErrorOccurred;
  }
}
