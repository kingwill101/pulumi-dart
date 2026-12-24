// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRulesAlertTriggerMetricTrigger({
  /// Evaluation of metric on a particular column.
  final pulumi.Input<String?>? metricColumn,

  /// Metric Trigger Type - 'Consecutive' or 'Total'.
  required final pulumi.Input<String> metricTriggerType,

  /// Evaluation operation for rule - 'Equal', 'GreaterThan', GreaterThanOrEqual', 'LessThan', or 'LessThanOrEqual'.
  required final pulumi.Input<String> operator,

  /// The threshold of the metric trigger. Values must be between 0 and 10000 inclusive.
  required final pulumi.Input<double> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricColumn': ?metricColumn,
      'metricTriggerType': metricTriggerType,
      'operator': operator,
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricColumn: pulumi.decodeOptionalInput(
        map['metricColumn'],
        pulumi.decodeString,
      ),
      metricTriggerType: pulumi.decodeInput(
        map['metricTriggerType'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
    );
  }
}
