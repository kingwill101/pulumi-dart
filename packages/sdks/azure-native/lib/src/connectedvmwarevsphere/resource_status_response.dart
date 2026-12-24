// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource status information.
class const ResourceStatusResponse({
  /// The last update time for this condition.
  required final pulumi.Input<String> lastUpdatedAt,

  /// A human readable message indicating details about the status.
  required final pulumi.Input<String> message,

  /// The reason for the condition's status.
  required final pulumi.Input<String> reason,

  /// Severity with which to treat failures of this type of condition.
  required final pulumi.Input<String> severity,

  /// Status of the condition.
  required final pulumi.Input<String> status,

  /// The type of the condition.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdatedAt': lastUpdatedAt,
      'message': message,
      'reason': reason,
      'severity': severity,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdatedAt: pulumi.decodeInput(
        map['lastUpdatedAt'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
