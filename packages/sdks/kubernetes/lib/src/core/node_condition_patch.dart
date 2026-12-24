// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeCondition contains condition information for a node.
class const NodeConditionPatch({
  /// Last time we got an update on a given condition.
  final pulumi.Input<String?>? lastHeartbeatTime,

  /// Last time the condition transit from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// Human readable message indicating details about last transition.
  final pulumi.Input<String?>? message,

  /// (brief) reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// Status of the condition, one of True, False, Unknown.
  final pulumi.Input<String?>? status,

  /// Type of node condition.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastHeartbeatTime': ?lastHeartbeatTime,
      'lastTransitionTime': ?lastTransitionTime,
      'message': ?message,
      'reason': ?reason,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastHeartbeatTime: pulumi.decodeOptionalInput(
        map['lastHeartbeatTime'],
        pulumi.decodeString,
      ),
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
