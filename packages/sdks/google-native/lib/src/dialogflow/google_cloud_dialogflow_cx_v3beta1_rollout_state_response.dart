// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the auto-rollout process.
class const GoogleCloudDialogflowCxV3beta1RolloutStateResponse({
  /// Start time of the current step.
  required final pulumi.Input<String> startTime,

  /// Display name of the current auto rollout step.
  required final pulumi.Input<String> step,

  /// Index of the current step in the auto rollout steps list.
  required final pulumi.Input<int> stepIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTime': startTime,
      'step': step,
      'stepIndex': stepIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      step: pulumi.decodeInput(map['step'], pulumi.decodeString),
      stepIndex: pulumi.decodeInput(map['stepIndex'], pulumi.decodeInt),
    );
  }
}
