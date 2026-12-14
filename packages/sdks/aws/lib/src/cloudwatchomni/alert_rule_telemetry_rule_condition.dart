// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AlertRuleTelemetryRuleCondition {
  /// Comparison operator applied to the thresholds. Valid values: `GT`, `LT`, `GTE`, `LTE`.
  final pulumi.Input<String> comparator;
  /// Value at which the alert enters the `CRITICAL` state.
  final pulumi.Input<double?>? criticalThreshold;
  /// Field of the query results that the thresholds are compared with.
  final pulumi.Input<String?>? thresholdField;
  /// How the thresholds are applied to query results. Valid values: `COUNT_OF_RESULTS`, `FIELD_VALUE`.
  final pulumi.Input<String> thresholdMode;
  /// Value at which the alert enters the `WARNING` state.
  final pulumi.Input<double?>? warningThreshold;

  /// Creates a new [AlertRuleTelemetryRuleCondition].
  /// [comparator] Comparison operator applied to the thresholds. Valid values: `GT`, `LT`, `GTE`, `LTE`.
  /// [criticalThreshold] Value at which the alert enters the `CRITICAL` state.
  /// [thresholdField] Field of the query results that the thresholds are compared with.
  /// [thresholdMode] How the thresholds are applied to query results. Valid values: `COUNT_OF_RESULTS`, `FIELD_VALUE`.
  /// [warningThreshold] Value at which the alert enters the `WARNING` state.
  const AlertRuleTelemetryRuleCondition({
    required this.comparator,
    this.criticalThreshold,
    this.thresholdField,
    required this.thresholdMode,
    this.warningThreshold,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparator': comparator,
      'criticalThreshold': ?criticalThreshold,
      'thresholdField': ?thresholdField,
      'thresholdMode': thresholdMode,
      'warningThreshold': ?warningThreshold,
    };
  }

  factory AlertRuleTelemetryRuleCondition.fromMap(Map<String, dynamic> map) {
    return AlertRuleTelemetryRuleCondition(
      comparator: pulumi.Input.fromValue(map['comparator'] as String),
      criticalThreshold: (() { final guardedValue = map['criticalThreshold']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as num).toDouble()); })(),
      thresholdField: (() { final guardedValue = map['thresholdField']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      thresholdMode: pulumi.Input.fromValue(map['thresholdMode'] as String),
      warningThreshold: (() { final guardedValue = map['warningThreshold']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as num).toDouble()); })(),
    );
  }
}
