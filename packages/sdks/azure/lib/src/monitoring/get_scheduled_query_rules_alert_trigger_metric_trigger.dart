// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetScheduledQueryRulesAlertTriggerMetricTrigger({
  required final pulumi.Input<String> metricColumn,
  required final pulumi.Input<String> metricTriggerType,

  /// Evaluation operation for rule.
  required final pulumi.Input<String> operator,

  /// Result or count threshold based on which rule should be triggered.
  required final pulumi.Input<double> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricColumn': metricColumn,
      'metricTriggerType': metricTriggerType,
      'operator': operator,
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricColumn: pulumi.decodeInput(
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
