// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_monitoring_v3_range_response.dart';

/// A MetricRange is used when each window is good when the value x of a single TimeSeries satisfies range.min &lt;= x &lt;= range.max. The provided TimeSeries must have ValueType = INT64 or ValueType = DOUBLE and MetricKind = GAUGE.
class const MetricRangeResponse({
  /// Range of values considered "good." For a one-sided range, set one bound to an infinite value.
  required final pulumi.Input<GoogleMonitoringV3RangeResponse> range,

  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying the TimeSeries to use for evaluating window quality.
  required final pulumi.Input<String> timeSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'range':
          pulumi.Input.mapInputValue<
            GoogleMonitoringV3RangeResponse,
            Map<String, dynamic>
          >(range, (value) => value.toMap()),
      'timeSeries': timeSeries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      range: pulumi.decodeObjectInput(
        map['range'],
        GoogleMonitoringV3RangeResponse.fromMap,
      ),
      timeSeries: pulumi.decodeInput(map['timeSeries'], pulumi.decodeString),
    );
  }
}
