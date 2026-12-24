// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represent a user-facing Error.
class const ErrorResponseDatastreamV1alpha1({
  /// Additional information about the error.
  required final pulumi.Input<Map<String, String>> details,

  /// The time when the error occurred.
  required final pulumi.Input<String> errorTime,

  /// A unique identifier for this specific error, allowing it to be traced throughout the system in logs and API responses.
  required final pulumi.Input<String> errorUuid,

  /// A message containing more information about the error that occurred.
  required final pulumi.Input<String> message,

  /// A title that explains the reason for the error.
  required final pulumi.Input<String> reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'errorTime': errorTime,
      'errorUuid': errorUuid,
      'message': message,
      'reason': reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorTime: pulumi.decodeInput(map['errorTime'], pulumi.decodeString),
      errorUuid: pulumi.decodeInput(map['errorUuid'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
    );
  }
}
