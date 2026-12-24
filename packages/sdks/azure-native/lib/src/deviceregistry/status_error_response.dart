// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_details_response.dart';

/// Defines the status config error properties.
class const StatusErrorResponse({
  /// Error code for classification of errors (ex: '400', '404', '500', etc.).
  required final pulumi.Input<String> code,

  /// Array of error details that describe the status of each error.
  required final pulumi.Input<List<ErrorDetailsResponse>> details,

  /// Human-readable helpful error message to provide additional context for error (e.g.,: “Capability ID 'foo' does not exist”).
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          pulumi.Input.mapInputValue<
            List<ErrorDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, ErrorDetailsResponse.fromMap),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
