// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HorizontalPodAutoscalerCondition describes the state of a HorizontalPodAutoscaler at a certain point.
class const HorizontalPodAutoscalerConditionPatchAutoscalingV2beta2({
  /// lastTransitionTime is the last time the condition transitioned from one status to another
  final pulumi.Input<String?>? lastTransitionTime,

  /// message is a human-readable explanation containing details about the transition
  final pulumi.Input<String?>? message,

  /// reason is the reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// status is the status of the condition (True, False, Unknown)
  final pulumi.Input<String?>? status,

  /// type describes the current condition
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
