// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UnitOperationCondition({
  /// (Output)
  /// Last time the condition transited from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// (Output)
  /// Human readable message indicating details about the last transition.
  final pulumi.Input<String?>? message,

  /// (Output)
  /// Brief reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// (Output)
  /// Status of the condition.
  /// Possible values:
  /// STATUS_UNKNOWN
  /// STATUS_TRUE
  /// STATUS_FALSE
  final pulumi.Input<String?>? status,

  /// (Output)
  /// Type of the condition.
  /// Possible values:
  /// TYPE_SCHEDULED
  /// TYPE_RUNNING
  /// TYPE_SUCCEEDED
  /// TYPE_CANCELLED
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': ?lastTransitionTime,
      'message': ?message,
      'reason': ?reason,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
