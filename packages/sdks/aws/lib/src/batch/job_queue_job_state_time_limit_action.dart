// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobQueueJobStateTimeLimitAction({
  /// Action to take when a job is at the head of the job queue in the specified state for the specified period of time. Valid values include `"CANCEL"`
  required final pulumi.Input<String> action,

  /// Approximate amount of time, in seconds, that must pass with the job in the specified state before the action is taken. Valid values include integers between `600` & `86400`
  required final pulumi.Input<int> maxTimeSeconds,

  /// Reason to log for the action being taken.
  required final pulumi.Input<String> reason,

  /// State of the job needed to trigger the action. Valid values include `"RUNNABLE"`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'maxTimeSeconds': maxTimeSeconds,
      'reason': reason,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      maxTimeSeconds: pulumi.decodeInput(
        map['maxTimeSeconds'],
        pulumi.decodeInt,
      ),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
