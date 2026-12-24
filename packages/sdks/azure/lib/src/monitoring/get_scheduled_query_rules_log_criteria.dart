// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_scheduled_query_rules_log_criteria_dimension.dart';

class const GetScheduledQueryRulesLogCriteria({
  /// A `dimension` block as defined below.
  required final pulumi.Input<List<GetScheduledQueryRulesLogCriteriaDimension>>
  dimensions,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<GetScheduledQueryRulesLogCriteriaDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  GetScheduledQueryRulesLogCriteriaDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetScheduledQueryRulesLogCriteriaDimension.fromMap,
        ),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
    );
  }
}
