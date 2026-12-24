// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains time series of various impacted metrics for an Azure SQL Database, Server or Elastic Pool Recommended Action.
class const RecommendedActionMetricInfoResponse({
  /// Gets the name of the metric. e.g., CPU, Number of Queries.
  required final pulumi.Input<String> metricName,

  /// Gets the start time of time interval given by this MetricInfo.
  required final pulumi.Input<String> startTime,

  /// Gets the duration of time interval for the value given by this MetricInfo. e.g., PT1H (1 hour)
  required final pulumi.Input<String> timeGrain,

  /// Gets the unit in which metric is measured. e.g., DTU, Frequency
  required final pulumi.Input<String> unit,

  /// Gets the value of the metric in the time interval given by this MetricInfo.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': metricName,
      'startTime': startTime,
      'timeGrain': timeGrain,
      'unit': unit,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      timeGrain: pulumi.decodeInput(map['timeGrain'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
