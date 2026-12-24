// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A TimeSeriesRatio specifies two TimeSeries to use for computing the good_service / total_service ratio. The specified TimeSeries must have ValueType = DOUBLE or ValueType = INT64 and must have MetricKind = DELTA or MetricKind = CUMULATIVE. The TimeSeriesRatio must specify exactly two of good, bad, and total, and the relationship good_service + bad_service = total_service will be assumed.
class const TimeSeriesRatioResponse({
  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying a TimeSeries quantifying bad service, either demanded service that was not provided or demanded service that was of inadequate quality. Must have ValueType = DOUBLE or ValueType = INT64 and must have MetricKind = DELTA or MetricKind = CUMULATIVE.
  required final pulumi.Input<String> badServiceFilter,

  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying a TimeSeries quantifying good service provided. Must have ValueType = DOUBLE or ValueType = INT64 and must have MetricKind = DELTA or MetricKind = CUMULATIVE.
  required final pulumi.Input<String> goodServiceFilter,

  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying a TimeSeries quantifying total demanded service. Must have ValueType = DOUBLE or ValueType = INT64 and must have MetricKind = DELTA or MetricKind = CUMULATIVE.
  required final pulumi.Input<String> totalServiceFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'badServiceFilter': badServiceFilter,
      'goodServiceFilter': goodServiceFilter,
      'totalServiceFilter': totalServiceFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      badServiceFilter: pulumi.decodeInput(
        map['badServiceFilter'],
        pulumi.decodeString,
      ),
      goodServiceFilter: pulumi.decodeInput(
        map['goodServiceFilter'],
        pulumi.decodeString,
      ),
      totalServiceFilter: pulumi.decodeInput(
        map['totalServiceFilter'],
        pulumi.decodeString,
      ),
    );
  }
}
