// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_rules_alert_v2_criteria_dimension.dart';
import 'scheduled_query_rules_alert_v2_criteria_failing_periods.dart';

class const ScheduledQueryRulesAlertV2Criteria({
  /// A `dimension` block as defined below.
  final pulumi.Input<List<ScheduledQueryRulesAlertV2CriteriaDimension>?>?
  dimensions,

  /// A `failingPeriods` block as defined below.
  final pulumi.Input<ScheduledQueryRulesAlertV2CriteriaFailingPeriods?>?
  failingPeriods,

  /// Specifies the column containing the metric measure number.
  ///
  /// &gt; **Note:** `metricMeasureColumn` is required if `timeAggregationMethod` is `Average`, `Maximum`, `Minimum`, or `Total`. And `metricMeasureColumn` can not be specified if `timeAggregationMethod` is `Count`.
  final pulumi.Input<String?>? metricMeasureColumn,

  /// Specifies the criteria operator. Possible values are `Equal`, `GreaterThan`, `GreaterThanOrEqual`, `LessThan`,and `LessThanOrEqual`.
  required final pulumi.Input<String> operator,

  /// The query to run on logs. The results returned by this query are used to populate the alert.
  required final pulumi.Input<String> query,

  /// Specifies the column containing the resource ID. The content of the column must be an uri formatted as resource ID.
  final pulumi.Input<String?>? resourceIdColumn,

  /// Specifies the criteria threshold value that activates the alert.
  required final pulumi.Input<double> threshold,

  /// The type of aggregation to apply to the data points in aggregation granularity. Possible values are `Average`, `Count`, `Maximum`, `Minimum`,and `Total`.
  required final pulumi.Input<String> timeAggregationMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduledQueryRulesAlertV2CriteriaDimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRulesAlertV2CriteriaDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failingPeriods':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledQueryRulesAlertV2CriteriaFailingPeriods,
            Map<String, dynamic>
          >(failingPeriods, (value) => value.toMap()),
      'metricMeasureColumn': ?metricMeasureColumn,
      'operator': operator,
      'query': query,
      'resourceIdColumn': ?resourceIdColumn,
      'threshold': threshold,
      'timeAggregationMethod': timeAggregationMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRulesAlertV2CriteriaDimension.fromMap,
        ),
      ),
      failingPeriods: pulumi.decodeOptionalObjectInput(
        map['failingPeriods'],
        ScheduledQueryRulesAlertV2CriteriaFailingPeriods.fromMap,
      ),
      metricMeasureColumn: pulumi.decodeOptionalInput(
        map['metricMeasureColumn'],
        pulumi.decodeString,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      resourceIdColumn: pulumi.decodeOptionalInput(
        map['resourceIdColumn'],
        pulumi.decodeString,
      ),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      timeAggregationMethod: pulumi.decodeInput(
        map['timeAggregationMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
