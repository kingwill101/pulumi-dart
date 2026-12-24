// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ReplicationControllerCondition describes the state of a replication controller at a certain point.
class const ReplicationControllerConditionPatch({
  /// The last time the condition transitioned from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// A human readable message indicating details about the transition.
  final pulumi.Input<String?>? message,

  /// The reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// Status of the condition, one of True, False, Unknown.
  final pulumi.Input<String?>? status,

  /// Type of replication controller condition.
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
