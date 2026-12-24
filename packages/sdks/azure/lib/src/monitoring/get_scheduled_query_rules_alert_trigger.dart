// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_scheduled_query_rules_alert_trigger_metric_trigger.dart';

class const GetScheduledQueryRulesAlertTrigger({
  required final pulumi.Input<
    List<GetScheduledQueryRulesAlertTriggerMetricTrigger>
  >
  metricTriggers,

  /// Evaluation operation for rule.
  required final pulumi.Input<String> operator,

  /// Result or count threshold based on which rule should be triggered.
  required final pulumi.Input<double> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricTriggers':
          pulumi.Input.mapInputValue<
            List<GetScheduledQueryRulesAlertTriggerMetricTrigger>,
            List<Map<String, dynamic>>
          >(
            metricTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  GetScheduledQueryRulesAlertTriggerMetricTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operator': operator,
      'threshold': threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricTriggers: pulumi.decodeInput(
        map['metricTriggers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetScheduledQueryRulesAlertTriggerMetricTrigger.fromMap,
        ),
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
    );
  }
}
