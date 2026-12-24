// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_monitoring_v3_range_response.dart';

/// A DistributionCut defines a TimeSeries and thresholds used for measuring good service and total service. The TimeSeries must have ValueType = DISTRIBUTION and MetricKind = DELTA or MetricKind = CUMULATIVE. The computed good_service will be the estimated count of values in the Distribution that fall within the specified min and max.
class const DistributionCutResponse({
  /// A monitoring filter (https://cloud.google.com/monitoring/api/v3/filters) specifying a TimeSeries aggregating values. Must have ValueType = DISTRIBUTION and MetricKind = DELTA or MetricKind = CUMULATIVE.
  required final pulumi.Input<String> distributionFilter,

  /// Range of values considered "good." For a one-sided range, set one bound to an infinite value.
  required final pulumi.Input<GoogleMonitoringV3RangeResponse> range,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionFilter': distributionFilter,
      'range':
          pulumi.Input.mapInputValue<
            GoogleMonitoringV3RangeResponse,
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
        GoogleMonitoringV3RangeResponse.fromMap,
      ),
    );
  }
}
