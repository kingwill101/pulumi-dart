// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expected_value_range_response.dart';

/// Details about impacted performance metrics. Applicable for performance related impact
class const PerformanceResponse({
  /// Observed value for the metric
  final pulumi.Input<double?>? actual,

  /// Threshold value for the metric
  final pulumi.Input<double?>? expected,

  /// Max and Min Threshold values for the metric
  final pulumi.Input<ExpectedValueRangeResponse?>? expectedValueRange,

  /// Name of the Metric examples:  Disk, IOPs, CPU, GPU, Memory, details can be found from /impactCategories API
  final pulumi.Input<String?>? metricName,

  /// Unit of the metric ex: Bytes, Percentage, Count, Seconds, Milliseconds, Bytes/Second, Count/Second, etc.., Other
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actual': ?actual,
      'expected': ?expected,
      'expectedValueRange':
          ?pulumi.Input.mapOptionalInputValue<
            ExpectedValueRangeResponse,
            Map<String, dynamic>
          >(expectedValueRange, (value) => value.toMap()),
      'metricName': ?metricName,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actual: pulumi.decodeOptionalInput(map['actual'], pulumi.decodeNumber),
      expected: pulumi.decodeOptionalInput(
        map['expected'],
        pulumi.decodeNumber,
      ),
      expectedValueRange: pulumi.decodeOptionalObjectInput(
        map['expectedValueRange'],
        ExpectedValueRangeResponse.fromMap,
      ),
      metricName: pulumi.decodeOptionalInput(
        map['metricName'],
        pulumi.decodeString,
      ),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
