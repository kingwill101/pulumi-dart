// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_stream_statistics_configuration_include_metric.dart';

class const MetricStreamStatisticsConfiguration({
  /// The additional statistics to stream for the metrics listed in `includeMetrics`.
  required final pulumi.Input<List<String>> additionalStatistics,

  /// An array that defines the metrics that are to have additional statistics streamed. See details below.
  required final pulumi.Input<
    List<MetricStreamStatisticsConfigurationIncludeMetric>
  >
  includeMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalStatistics': additionalStatistics,
      'includeMetrics':
          pulumi.Input.mapInputValue<
            List<MetricStreamStatisticsConfigurationIncludeMetric>,
            List<Map<String, dynamic>>
          >(
            includeMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  MetricStreamStatisticsConfigurationIncludeMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalStatistics: pulumi.decodeInput(
        map['additionalStatistics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeMetrics: pulumi.decodeInput(
        map['includeMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          MetricStreamStatisticsConfigurationIncludeMetric.fromMap,
        ),
      ),
    );
  }
}
