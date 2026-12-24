// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_failing_periods.dart';
import 'dimension.dart';

/// A condition of the scheduled query rule.
class const Condition({
  /// The extent of deviation required to trigger an alert. Allowed values are 'Low', 'Medium' and 'High'. This will affect how tight the threshold is to the metric series pattern. Relevant only for dynamic threshold rules of the kind LogAlert.
  final pulumi.Input<String?>? alertSensitivity,

  /// Specifies the type of threshold criteria
  final pulumi.Input<dynamic>? criterionType,

  /// List of Dimensions conditions. Relevant only for rules of the kind LogAlert and LogToMetric.
  final pulumi.Input<List<Dimension>?>? dimensions,

  /// The minimum number of violations required within the selected lookback time window required to raise an alert. Relevant only for rules of the kind LogAlert.
  final pulumi.Input<ConditionFailingPeriods?>? failingPeriods,

  /// Use this option to set the date from which to start learning the metric historical data and calculate the dynamic thresholds (in ISO8601 format). Relevant only for dynamic threshold rules of the kind LogAlert.
  final pulumi.Input<String?>? ignoreDataBefore,

  /// The column containing the metric measure number. Relevant only for rules of the kind LogAlert.
  final pulumi.Input<String?>? metricMeasureColumn,

  /// The name of the metric to be sent. Relevant and required only for rules of the kind LogToMetric.
  final pulumi.Input<String?>? metricName,

  /// The minimum results count that should be found for triggering an alert. Relevant only for rules of the kind SimpleLogAlert.
  final pulumi.Input<double?>? minRecurrenceCount,

  /// The criteria operator. Relevant and required only for rules of the kind LogAlert.
  final pulumi.Input<dynamic>? operator,

  /// Log query alert
  final pulumi.Input<String?>? query,

  /// The column containing the resource id. The content of the column must be a uri formatted as resource id. Relevant only for rules of the kind LogAlert.
  final pulumi.Input<String?>? resourceIdColumn,

  /// the criteria threshold value that activates the alert. Relevant and required only for static threshold rules of the kind LogAlert.
  final pulumi.Input<double?>? threshold,

  /// Aggregation type. Relevant and required only for rules of the kind LogAlert.
  final pulumi.Input<dynamic>? timeAggregation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertSensitivity': ?alertSensitivity,
      'criterionType': ?criterionType,
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Dimension>,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) => pulumi.Input.encodeList<Dimension, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'failingPeriods':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionFailingPeriods,
            Map<String, dynamic>
          >(failingPeriods, (value) => value.toMap()),
      'ignoreDataBefore': ?ignoreDataBefore,
      'metricMeasureColumn': ?metricMeasureColumn,
      'metricName': ?metricName,
      'minRecurrenceCount': ?minRecurrenceCount,
      'operator': ?operator,
      'query': ?query,
      'resourceIdColumn': ?resourceIdColumn,
      'threshold': ?threshold,
      'timeAggregation': ?timeAggregation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertSensitivity: pulumi.decodeOptionalInput(
        map['alertSensitivity'],
        pulumi.decodeString,
      ),
      criterionType: pulumi.decodeOptionalInput(
        map['criterionType'],
        (value) => value,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(value, Dimension.fromMap),
      ),
      failingPeriods: pulumi.decodeOptionalObjectInput(
        map['failingPeriods'],
        ConditionFailingPeriods.fromMap,
      ),
      ignoreDataBefore: pulumi.decodeOptionalInput(
        map['ignoreDataBefore'],
        pulumi.decodeString,
      ),
      metricMeasureColumn: pulumi.decodeOptionalInput(
        map['metricMeasureColumn'],
        pulumi.decodeString,
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      minRecurrenceCount: pulumi.decodeOptionalInput(
        map['minRecurrenceCount'],
        pulumi.decodeNumber,
      ),
      operator: pulumi.decodeOptionalInput(map['operator'], (value) => value),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      resourceIdColumn: pulumi.decodeOptionalInput(
        map['resourceIdColumn'],
        pulumi.decodeString,
      ),
      threshold: pulumi.decodeOptionalInput(
        map['threshold'],
        pulumi.decodeNumber,
      ),
      timeAggregation: pulumi.decodeOptionalInput(
        map['timeAggregation'],
        (value) => value,
      ),
    );
  }
}
