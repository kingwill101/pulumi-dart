// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SloWindowsBasedSliGoodTotalRatioThresholdPerformanceGoodTotalRatio({
  /// A TimeSeries [monitoring filter](https://cloud.google.com/monitoring/api/v3/filters)
  /// quantifying bad service provided, either demanded service that
  /// was not provided or demanded service that was of inadequate
  /// quality. Exactly two of
  /// good, bad, or total service filter must be defined (where
  /// good + bad = total is assumed)
  /// Must have ValueType = DOUBLE or ValueType = INT64 and
  /// must have MetricKind = DELTA or MetricKind = CUMULATIVE.
  final pulumi.Input<String?>? badServiceFilter,

  /// A TimeSeries [monitoring filter](https://cloud.google.com/monitoring/api/v3/filters)
  /// quantifying good service provided. Exactly two of
  /// good, bad, or total service filter must be defined (where
  /// good + bad = total is assumed)
  /// Must have ValueType = DOUBLE or ValueType = INT64 and
  /// must have MetricKind = DELTA or MetricKind = CUMULATIVE.
  final pulumi.Input<String?>? goodServiceFilter,

  /// A TimeSeries [monitoring filter](https://cloud.google.com/monitoring/api/v3/filters)
  /// quantifying total demanded service. Exactly two of
  /// good, bad, or total service filter must be defined (where
  /// good + bad = total is assumed)
  /// Must have ValueType = DOUBLE or ValueType = INT64 and
  /// must have MetricKind = DELTA or MetricKind = CUMULATIVE.
  final pulumi.Input<String?>? totalServiceFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'badServiceFilter': ?badServiceFilter,
      'goodServiceFilter': ?goodServiceFilter,
      'totalServiceFilter': ?totalServiceFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      badServiceFilter: pulumi.decodeOptionalInput(
        map['badServiceFilter'],
        pulumi.decodeString,
      ),
      goodServiceFilter: pulumi.decodeOptionalInput(
        map['goodServiceFilter'],
        pulumi.decodeString,
      ),
      totalServiceFilter: pulumi.decodeOptionalInput(
        map['totalServiceFilter'],
        pulumi.decodeString,
      ),
    );
  }
}
