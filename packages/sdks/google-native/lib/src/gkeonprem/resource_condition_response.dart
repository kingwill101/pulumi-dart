// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceCondition provides a standard mechanism for higher-level status reporting from controller.
class const ResourceConditionResponse({
  /// Last time the condition transit from one status to another.
  required final pulumi.Input<String> lastTransitionTime,

  /// Human-readable message indicating details about last transition.
  required final pulumi.Input<String> message,

  /// Machine-readable message indicating details about last transition.
  required final pulumi.Input<String> reason,

  /// state of the condition.
  required final pulumi.Input<String> state,

  /// Type of the condition. (e.g., ClusterRunning, NodePoolRunning or ServerSidePreflightReady)
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': lastTransitionTime,
      'message': message,
      'reason': reason,
      'state': state,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastTransitionTime: pulumi.decodeInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
