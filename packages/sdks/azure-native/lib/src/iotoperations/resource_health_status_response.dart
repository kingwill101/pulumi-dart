// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the health state of a resource.
class const ResourceHealthStatusResponse({
  /// The timestamp (RFC3339) when the health status last changed.
  required final pulumi.Input<String> lastTransitionTime,

  /// The timestamp (RFC3339) when the health status was last updated, even if the status did not change.
  required final pulumi.Input<String> lastUpdateTime,

  /// A human-readable message describing the last transition.
  required final pulumi.Input<String> message,

  /// Unique, CamelCase reason code describing the cause of the last health state transition.
  required final pulumi.Input<String> reasonCode,

  /// The high-level health status of the resource.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': lastTransitionTime,
      'lastUpdateTime': lastUpdateTime,
      'message': message,
      'reasonCode': reasonCode,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastTransitionTime: pulumi.decodeInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      lastUpdateTime: pulumi.decodeInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reasonCode: pulumi.decodeInput(map['reasonCode'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
