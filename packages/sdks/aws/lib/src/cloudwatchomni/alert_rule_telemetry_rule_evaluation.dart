// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleTelemetryRuleEvaluation({
  /// Interval between evaluations, in seconds. Valid values: `30`, `60`, `120`, `300`, `600`, `900`, `1800`, `3600`.
  required final pulumi.Input<int> intervalSeconds,

  /// How long a breach must last before the alert fires, in seconds. Must be a multiple of `intervalSeconds`.
  final pulumi.Input<int?>? pendingDurationSeconds,

  /// How long a recovery must last before the alert clears, in seconds. Must be a multiple of `intervalSeconds`.
  final pulumi.Input<int?>? recoveryDurationSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalSeconds': intervalSeconds,
      'pendingDurationSeconds': ?pendingDurationSeconds,
      'recoveryDurationSeconds': ?recoveryDurationSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalSeconds: pulumi.decodeInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
      pendingDurationSeconds: pulumi.decodeOptionalInput(
        map['pendingDurationSeconds'],
        pulumi.decodeInt,
      ),
      recoveryDurationSeconds: pulumi.decodeOptionalInput(
        map['recoveryDurationSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
