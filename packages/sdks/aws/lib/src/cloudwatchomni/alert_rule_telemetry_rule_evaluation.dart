// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AlertRuleTelemetryRuleEvaluation {
  /// Interval between evaluations, in seconds. Valid values: `30`, `60`, `120`, `300`, `600`, `900`, `1800`, `3600`.
  final pulumi.Input<int> intervalSeconds;
  /// How long a breach must last before the alert fires, in seconds. Must be a multiple of `intervalSeconds`.
  final pulumi.Input<int?>? pendingDurationSeconds;
  /// How long a recovery must last before the alert clears, in seconds. Must be a multiple of `intervalSeconds`.
  final pulumi.Input<int?>? recoveryDurationSeconds;

  /// Creates a new [AlertRuleTelemetryRuleEvaluation].
  /// [intervalSeconds] Interval between evaluations, in seconds. Valid values: `30`, `60`, `120`, `300`, `600`, `900`, `1800`, `3600`.
  /// [pendingDurationSeconds] How long a breach must last before the alert fires, in seconds. Must be a multiple of `intervalSeconds`.
  /// [recoveryDurationSeconds] How long a recovery must last before the alert clears, in seconds. Must be a multiple of `intervalSeconds`.
  const AlertRuleTelemetryRuleEvaluation({
    required this.intervalSeconds,
    this.pendingDurationSeconds,
    this.recoveryDurationSeconds,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalSeconds': intervalSeconds,
      'pendingDurationSeconds': ?pendingDurationSeconds,
      'recoveryDurationSeconds': ?recoveryDurationSeconds,
    };
  }

  factory AlertRuleTelemetryRuleEvaluation.fromMap(Map<String, dynamic> map) {
    return AlertRuleTelemetryRuleEvaluation(
      intervalSeconds: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['intervalSeconds'])),
      pendingDurationSeconds: (() { final guardedValue = map['pendingDurationSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      recoveryDurationSeconds: (() { final guardedValue = map['recoveryDurationSeconds']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
