// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleTelemetryRuleCondition({
  /// Comparison operator applied to the thresholds. Valid values: `GT`, `LT`, `GTE`, `LTE`.
  required final pulumi.Input<String> comparator,

  /// Value at which the alert enters the `CRITICAL` state.
  final pulumi.Input<double?>? criticalThreshold,

  /// Field of the query results that the thresholds are compared with.
  final pulumi.Input<String?>? thresholdField,

  /// How the thresholds are applied to query results. Valid values: `COUNT_OF_RESULTS`, `FIELD_VALUE`.
  required final pulumi.Input<String> thresholdMode,

  /// Value at which the alert enters the `WARNING` state.
  final pulumi.Input<double?>? warningThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparator': comparator,
      'criticalThreshold': ?criticalThreshold,
      'thresholdField': ?thresholdField,
      'thresholdMode': thresholdMode,
      'warningThreshold': ?warningThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparator: pulumi.decodeInput(map['comparator'], pulumi.decodeString),
      criticalThreshold: pulumi.decodeOptionalInput(
        map['criticalThreshold'],
        pulumi.decodeNumber,
      ),
      thresholdField: pulumi.decodeOptionalInput(
        map['thresholdField'],
        pulumi.decodeString,
      ),
      thresholdMode: pulumi.decodeInput(
        map['thresholdMode'],
        pulumi.decodeString,
      ),
      warningThreshold: pulumi.decodeOptionalInput(
        map['warningThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
