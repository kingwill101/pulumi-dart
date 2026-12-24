// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTerminalCondition({
  /// (Output)
  /// A reason for the execution condition.
  final pulumi.Input<String?>? executionReason,

  /// (Output)
  /// Last time the condition transitioned from one status to another.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? lastTransitionTime,

  /// (Output)
  /// Human readable message indicating details about the current status.
  final pulumi.Input<String?>? message,

  /// (Output)
  /// A common (service-level) reason for this condition.
  final pulumi.Input<String?>? reason,

  /// (Output)
  /// A reason for the revision condition.
  final pulumi.Input<String?>? revisionReason,

  /// (Output)
  /// How to interpret failures of this condition, one of Error, Warning, Info
  final pulumi.Input<String?>? severity,

  /// (Output)
  /// State of the condition.
  final pulumi.Input<String?>? state,

  /// (Output)
  /// type is used to communicate the status of the reconciliation process. See also: https://github.com/knative/serving/blob/main/docs/spec/errors.md#error-conditions-and-reporting Types common to all resources include: * "Ready": True when the Resource is ready.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionReason': ?executionReason,
      'lastTransitionTime': ?lastTransitionTime,
      'message': ?message,
      'reason': ?reason,
      'revisionReason': ?revisionReason,
      'severity': ?severity,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionReason: pulumi.decodeOptionalInput(
        map['executionReason'],
        pulumi.decodeString,
      ),
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      revisionReason: pulumi.decodeOptionalInput(
        map['revisionReason'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
