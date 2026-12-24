// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the auto-rollout process.
class const GoogleCloudDialogflowCxV3beta1RolloutState({
  /// Start time of the current step.
  final pulumi.Input<String?>? startTime,

  /// Display name of the current auto rollout step.
  final pulumi.Input<String?>? step,

  /// Index of the current step in the auto rollout steps list.
  final pulumi.Input<int?>? stepIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTime': ?startTime,
      'step': ?step,
      'stepIndex': ?stepIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      step: pulumi.decodeOptionalInput(map['step'], pulumi.decodeString),
      stepIndex: pulumi.decodeOptionalInput(map['stepIndex'], pulumi.decodeInt),
    );
  }
}
