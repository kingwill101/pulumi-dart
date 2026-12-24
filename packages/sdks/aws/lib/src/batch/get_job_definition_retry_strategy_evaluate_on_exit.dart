// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionRetryStrategyEvaluateOnExit({
  /// Action to take if all of the specified conditions (onStatusReason, onReason, and onExitCode) are met. The values aren't case sensitive.
  required final pulumi.Input<String> action,

  /// Glob pattern to match against the decimal representation of the ExitCode returned for a job.
  required final pulumi.Input<String> onExitCode,

  /// Glob pattern to match against the Reason returned for a job.
  required final pulumi.Input<String> onReason,

  /// Glob pattern to match against the StatusReason returned for a job.
  required final pulumi.Input<String> onStatusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'onExitCode': onExitCode,
      'onReason': onReason,
      'onStatusReason': onStatusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      onExitCode: pulumi.decodeInput(map['onExitCode'], pulumi.decodeString),
      onReason: pulumi.decodeInput(map['onReason'], pulumi.decodeString),
      onStatusReason: pulumi.decodeInput(
        map['onStatusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
