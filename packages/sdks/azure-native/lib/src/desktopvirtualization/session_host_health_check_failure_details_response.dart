// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains details on the failure.
class const SessionHostHealthCheckFailureDetailsResponse({
  /// Error code corresponding for the failure.
  required final pulumi.Input<int> errorCode,

  /// The timestamp of the last update.
  required final pulumi.Input<String> lastHealthCheckDateTime,

  /// Failure message: hints on what is wrong and how to recover.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'lastHealthCheckDateTime': lastHealthCheckDateTime,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeInt),
      lastHealthCheckDateTime: pulumi.decodeInput(
        map['lastHealthCheckDateTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
