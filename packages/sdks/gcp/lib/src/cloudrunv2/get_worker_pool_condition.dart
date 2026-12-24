// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolCondition({
  /// A reason for the execution condition.
  required final pulumi.Input<String> executionReason,

  /// Last time the condition transitioned from one status to another.
  ///
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  required final pulumi.Input<String> lastTransitionTime,

  /// Human readable message indicating details about the current status.
  required final pulumi.Input<String> message,

  /// A common (workerPool-level) reason for this condition.
  required final pulumi.Input<String> reason,

  /// A reason for the revision condition.
  required final pulumi.Input<String> revisionReason,

  /// How to interpret failures of this condition, one of Error, Warning, Info
  required final pulumi.Input<String> severity,

  /// State of the condition.
  required final pulumi.Input<String> state,

  /// type is used to communicate the status of the reconciliation process. See also: https://github.com/knative/serving/blob/main/docs/spec/errors.md#error-conditions-and-reporting Types common to all resources include: * "Ready": True when the Resource is ready.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionReason': executionReason,
      'lastTransitionTime': lastTransitionTime,
      'message': message,
      'reason': reason,
      'revisionReason': revisionReason,
      'severity': severity,
      'state': state,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionReason: pulumi.decodeInput(
        map['executionReason'],
        pulumi.decodeString,
      ),
      lastTransitionTime: pulumi.decodeInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      revisionReason: pulumi.decodeInput(
        map['revisionReason'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
