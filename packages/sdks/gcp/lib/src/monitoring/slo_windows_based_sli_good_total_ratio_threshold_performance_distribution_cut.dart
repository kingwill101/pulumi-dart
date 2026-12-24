// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slo_windows_based_sli_good_total_ratio_threshold_performance_distribution_cut_range.dart';

class const SloWindowsBasedSliGoodTotalRatioThresholdPerformanceDistributionCut({
  /// A TimeSeries [monitoring filter](https://cloud.google.com/monitoring/api/v3/filters)
  /// aggregating values to quantify the good service provided.
  /// Must have ValueType = DISTRIBUTION and
  /// MetricKind = DELTA or MetricKind = CUMULATIVE.
  required final pulumi.Input<String> distributionFilter,

  /// Range of numerical values. The computed goodService
  /// will be the count of values x in the Distribution such
  /// that range.min &lt;= x &lt;= range.max. inclusive of min and
  /// max. Open ranges can be defined by setting
  /// just one of min or max.
  /// Structure is documented below.
  required final pulumi.Input<
    SloWindowsBasedSliGoodTotalRatioThresholdPerformanceDistributionCutRange
  >
  range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionFilter': distributionFilter,
      'range':
          pulumi.Input.mapInputValue<
            SloWindowsBasedSliGoodTotalRatioThresholdPerformanceDistributionCutRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionFilter: pulumi.decodeInput(
        map['distributionFilter'],
        pulumi.decodeString,
      ),
      range: pulumi.decodeObjectInput(
        map['range'],
        SloWindowsBasedSliGoodTotalRatioThresholdPerformanceDistributionCutRange
            .fromMap,
      ),
    );
  }
}
