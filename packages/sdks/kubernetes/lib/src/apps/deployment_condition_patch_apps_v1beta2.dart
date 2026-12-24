// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DeploymentCondition describes the state of a deployment at a certain point.
class const DeploymentConditionPatchAppsV1beta2({
  /// Last time the condition transitioned from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// The last time this condition was updated.
  final pulumi.Input<String?>? lastUpdateTime,

  /// A human readable message indicating details about the transition.
  final pulumi.Input<String?>? message,

  /// The reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// Status of the condition, one of True, False, Unknown.
  final pulumi.Input<String?>? status,

  /// Type of deployment condition.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastTransitionTime': ?lastTransitionTime,
      'lastUpdateTime': ?lastUpdateTime,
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
      lastUpdateTime: pulumi.decodeOptionalInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
