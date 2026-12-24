// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slo_windows_based_sli_metric_sum_in_range_range.dart';

class const SloWindowsBasedSliMetricSumInRange({
  /// Range of numerical values. The computed goodService
  /// will be the count of values x in the Distribution such
  /// that range.min &lt;= x &lt;= range.max. inclusive of min and
  /// max. Open ranges can be defined by setting
  /// just one of min or max. Summed value `X` should satisfy
  /// `range.min &lt;= X &lt;= range.max` for a good window.
  /// Structure is documented below.
  required final pulumi.Input<SloWindowsBasedSliMetricSumInRangeRange> range,

  /// A [monitoring filter](https://cloud.google.com/monitoring/api/v3/filters)
  /// specifying the TimeSeries to use for evaluating window
  /// quality. The provided TimeSeries must have
  /// ValueType = INT64 or ValueType = DOUBLE and
  /// MetricKind = GAUGE.
  /// Summed value `X` should satisfy
  /// `range.min &lt;= X &lt;= range.max` for a good window.
  required final pulumi.Input<String> timeSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'range':
          pulumi.Input.mapInputValue<
            SloWindowsBasedSliMetricSumInRangeRange,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'timeSeries': timeSeries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      range: pulumi.decodeObjectInput(
        map['range'],
        SloWindowsBasedSliMetricSumInRangeRange.fromMap,
      ),
      timeSeries: pulumi.decodeInput(map['timeSeries'], pulumi.decodeString),
    );
  }
}
