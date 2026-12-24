// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PodCondition contains details for the current condition of this pod.
class const PodConditionPatch({
  /// Last time we probed the condition.
  final pulumi.Input<String?>? lastProbeTime,

  /// Last time the condition transitioned from one status to another.
  final pulumi.Input<String?>? lastTransitionTime,

  /// Human-readable message indicating details about last transition.
  final pulumi.Input<String?>? message,

  /// If set, this represents the .metadata.generation that the pod condition was set based upon.
  final pulumi.Input<int?>? observedGeneration,

  /// Unique, one-word, CamelCase reason for the condition's last transition.
  final pulumi.Input<String?>? reason,

  /// Status is the status of the condition. Can be True, False, Unknown. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-conditions
  final pulumi.Input<String?>? status,

  /// Type is the type of the condition. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#pod-conditions
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastProbeTime': ?lastProbeTime,
      'lastTransitionTime': ?lastTransitionTime,
      'message': ?message,
      'observedGeneration': ?observedGeneration,
      'reason': ?reason,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastProbeTime: pulumi.decodeOptionalInput(
        map['lastProbeTime'],
        pulumi.decodeString,
      ),
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
