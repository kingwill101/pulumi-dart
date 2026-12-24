// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A filter that ranks streams based on their statistical relation to other streams in a request. Note: This field is deprecated and completely ignored by the API.
class const StatisticalTimeSeriesFilterResponse({
  /// How many time series to output.
  required final pulumi.Input<int> numTimeSeries,

  /// rankingMethod is applied to a set of time series, and then the produced value for each individual time series is used to compare a given time series to others. These are methods that cannot be applied stream-by-stream, but rather require the full context of a request to evaluate time series.
  required final pulumi.Input<String> rankingMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numTimeSeries': numTimeSeries,
      'rankingMethod': rankingMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numTimeSeries: pulumi.decodeInput(map['numTimeSeries'], pulumi.decodeInt),
      rankingMethod: pulumi.decodeInput(
        map['rankingMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
