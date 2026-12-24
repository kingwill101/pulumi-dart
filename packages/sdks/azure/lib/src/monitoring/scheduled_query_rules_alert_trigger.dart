// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_rules_alert_trigger_metric_trigger.dart';

class const ScheduledQueryRulesAlertTrigger({
  /// A `metricTrigger` block as defined above. Trigger condition for metric query rule.
  final pulumi.Input<ScheduledQueryRulesAlertTriggerMetricTrigger?>?
  metricTrigger,

  /// Evaluation operation for rule - 'GreaterThan', GreaterThanOrEqual', 'LessThan', or 'LessThanOrEqual'.
  required final pulumi.Input<String> operator,

  /// Result or count threshold based on which rule should be triggered. Values must be between 0 and 10000 inclusive.
  required final pulumi.Input<double> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledQueryRulesAlertTriggerMetricTrigger,
            Map<String, dynamic>
          >(metricTrigger, (value) => value.toMap()),
      'operator': operator,
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricTrigger: pulumi.decodeOptionalObjectInput(
        map['metricTrigger'],
        ScheduledQueryRulesAlertTriggerMetricTrigger.fromMap,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
    );
  }
}
