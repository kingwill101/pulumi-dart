// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slo_windows_based_sli_good_total_ratio_threshold.dart';
import 'slo_windows_based_sli_metric_mean_in_range.dart';
import 'slo_windows_based_sli_metric_sum_in_range.dart';

class const SloWindowsBasedSli({
  /// A TimeSeries [monitoring filter](https://cloud.google.com/monitoring/api/v3/filters)
  /// with ValueType = BOOL. The window is good if any true values
  /// appear in the window. One of `goodBadMetricFilter`,
  /// `goodTotalRatioThreshold`, `metricMeanInRange`,
  /// `metricSumInRange` must be set for `windowsBasedSli`.
  final pulumi.Input<String?>? goodBadMetricFilter,

  /// Criterion that describes a window as good if its performance is
  /// high enough. One of `goodBadMetricFilter`,
  /// `goodTotalRatioThreshold`, `metricMeanInRange`,
  /// `metricSumInRange` must be set for `windowsBasedSli`.
  /// Structure is documented below.
  final pulumi.Input<SloWindowsBasedSliGoodTotalRatioThreshold?>?
  goodTotalRatioThreshold,

  /// Criterion that describes a window as good if the metric's value
  /// is in a good range, *averaged* across returned streams.
  /// One of `goodBadMetricFilter`,
  /// `goodTotalRatioThreshold`, `metricMeanInRange`,
  /// `metricSumInRange` must be set for `windowsBasedSli`.
  /// Average value X of `timeSeries` should satisfy
  /// `range.min &lt;= X &lt;= range.max` for a good window.
  /// Structure is documented below.
  final pulumi.Input<SloWindowsBasedSliMetricMeanInRange?>? metricMeanInRange,

  /// Criterion that describes a window as good if the metric's value
  /// is in a good range, *summed* across returned streams.
  /// Summed value `X` of `timeSeries` should satisfy
  /// `range.min &lt;= X &lt;= range.max` for a good window.
  /// One of `goodBadMetricFilter`,
  /// `goodTotalRatioThreshold`, `metricMeanInRange`,
  /// `metricSumInRange` must be set for `windowsBasedSli`.
  /// Structure is documented below.
  final pulumi.Input<SloWindowsBasedSliMetricSumInRange?>? metricSumInRange,

  /// Duration over which window quality is evaluated, given as a
  /// duration string "{X}s" representing X seconds. Must be an
  /// integer fraction of a day and at least 60s.
  final pulumi.Input<String?>? windowPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'goodBadMetricFilter': ?goodBadMetricFilter,
      'goodTotalRatioThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliGoodTotalRatioThreshold,
            Map<String, dynamic>
          >(goodTotalRatioThreshold, (value) => value.toMap()),
      'metricMeanInRange':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliMetricMeanInRange,
            Map<String, dynamic>
          >(metricMeanInRange, (value) => value.toMap()),
      'metricSumInRange':
          ?pulumi.Input.mapOptionalInputValue<
            SloWindowsBasedSliMetricSumInRange,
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
        SloWindowsBasedSliGoodTotalRatioThreshold.fromMap,
      ),
      metricMeanInRange: pulumi.decodeOptionalObjectInput(
        map['metricMeanInRange'],
        SloWindowsBasedSliMetricMeanInRange.fromMap,
      ),
      metricSumInRange: pulumi.decodeOptionalObjectInput(
        map['metricSumInRange'],
        SloWindowsBasedSliMetricSumInRange.fromMap,
      ),
      windowPeriod: pulumi.decodeOptionalInput(
        map['windowPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
