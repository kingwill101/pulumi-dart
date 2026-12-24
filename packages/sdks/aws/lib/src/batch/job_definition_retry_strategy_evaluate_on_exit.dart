// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobDefinitionRetryStrategyEvaluateOnExit({
  /// Action to take if all of the specified conditions are met. The values are not case sensitive. Valid values: `retry`, `exit`.
  required final pulumi.Input<String> action,

  /// Glob pattern to match against the decimal representation of the exit code returned for a job.
  final pulumi.Input<String?>? onExitCode,

  /// Glob pattern to match against the reason returned for a job.
  final pulumi.Input<String?>? onReason,

  /// Glob pattern to match against the status reason returned for a job.
  final pulumi.Input<String?>? onStatusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'onExitCode': ?onExitCode,
      'onReason': ?onReason,
      'onStatusReason': ?onStatusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      onExitCode: pulumi.decodeOptionalInput(
        map['onExitCode'],
        pulumi.decodeString,
      ),
      onReason: pulumi.decodeOptionalInput(
        map['onReason'],
        pulumi.decodeString,
      ),
      onStatusReason: pulumi.decodeOptionalInput(
        map['onStatusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
