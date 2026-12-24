// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_range.dart';
import 'performance_threshold.dart';

/// A WindowsBasedSli defines good_service as the count of time windows for which the provided service was of good quality. Criteria for determining if service was good are embedded in the window_criterion.
class const WindowsBasedSli({
  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying a TimeSeries with ValueType = BOOL. The window is good if any true values appear in the window.
  final pulumi.Input<String?>? goodBadMetricFilter,

  /// A window is good if its performance is high enough.
  final pulumi.Input<PerformanceThreshold?>? goodTotalRatioThreshold,

  /// A window is good if the metric's value is in a good range, averaged across returned streams.
  final pulumi.Input<MetricRange?>? metricMeanInRange,

  /// A window is good if the metric's value is in a good range, summed across returned streams.
  final pulumi.Input<MetricRange?>? metricSumInRange,

  /// Duration over which window quality is evaluated. Must be an integer fraction of a day and at least 60s.
  final pulumi.Input<String?>? windowPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goodBadMetricFilter': ?goodBadMetricFilter,
      'goodTotalRatioThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceThreshold,
            Map<String, dynamic>
          >(goodTotalRatioThreshold, (value) => value.toMap()),
      'metricMeanInRange':
          ?pulumi.Input.mapOptionalInputValue<
            MetricRange,
            Map<String, dynamic>
          >(metricMeanInRange, (value) => value.toMap()),
      'metricSumInRange':
          ?pulumi.Input.mapOptionalInputValue<
            MetricRange,
            Map<String, dynamic>
          >(metricSumInRange, (value) => value.toMap()),
      'windowPeriod': ?windowPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goodBadMetricFilter: pulumi.decodeOptionalInput(
        map['goodBadMetricFilter'],
        pulumi.decodeString,
      ),
      goodTotalRatioThreshold: pulumi.decodeOptionalObjectInput(
        map['goodTotalRatioThreshold'],
        PerformanceThreshold.fromMap,
      ),
      metricMeanInRange: pulumi.decodeOptionalObjectInput(
        map['metricMeanInRange'],
        MetricRange.fromMap,
      ),
      metricSumInRange: pulumi.decodeOptionalObjectInput(
        map['metricSumInRange'],
        MetricRange.fromMap,
      ),
      windowPeriod: pulumi.decodeOptionalInput(
        map['windowPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
