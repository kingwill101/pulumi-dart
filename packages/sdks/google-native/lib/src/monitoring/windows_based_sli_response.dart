// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_range_response.dart';
import 'performance_threshold_response.dart';

/// A WindowsBasedSli defines good_service as the count of time windows for which the provided service was of good quality. Criteria for determining if service was good are embedded in the window_criterion.
class const WindowsBasedSliResponse({
  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying a TimeSeries with ValueType = BOOL. The window is good if any true values appear in the window.
  required final pulumi.Input<String> goodBadMetricFilter,

  /// A window is good if its performance is high enough.
  required final pulumi.Input<PerformanceThresholdResponse>
  goodTotalRatioThreshold,

  /// A window is good if the metric's value is in a good range, averaged across returned streams.
  required final pulumi.Input<MetricRangeResponse> metricMeanInRange,

  /// A window is good if the metric's value is in a good range, summed across returned streams.
  required final pulumi.Input<MetricRangeResponse> metricSumInRange,

  /// Duration over which window quality is evaluated. Must be an integer fraction of a day and at least 60s.
  required final pulumi.Input<String> windowPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goodBadMetricFilter': goodBadMetricFilter,
      'goodTotalRatioThreshold':
          pulumi.Input.mapInputValue<
            PerformanceThresholdResponse,
            Map<String, dynamic>
          >(goodTotalRatioThreshold, (value) => value.toMap()),
      'metricMeanInRange':
          pulumi.Input.mapInputValue<MetricRangeResponse, Map<String, dynamic>>(
            metricMeanInRange,
            (value) => value.toMap(),
          ),
      'metricSumInRange':
          pulumi.Input.mapInputValue<MetricRangeResponse, Map<String, dynamic>>(
            metricSumInRange,
            (value) => value.toMap(),
          ),
      'windowPeriod': windowPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goodBadMetricFilter: pulumi.decodeInput(
        map['goodBadMetricFilter'],
        pulumi.decodeString,
      ),
      goodTotalRatioThreshold: pulumi.decodeObjectInput(
        map['goodTotalRatioThreshold'],
        PerformanceThresholdResponse.fromMap,
      ),
      metricMeanInRange: pulumi.decodeObjectInput(
        map['metricMeanInRange'],
        MetricRangeResponse.fromMap,
      ),
      metricSumInRange: pulumi.decodeObjectInput(
        map['metricSumInRange'],
        MetricRangeResponse.fromMap,
      ),
      windowPeriod: pulumi.decodeInput(
        map['windowPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
