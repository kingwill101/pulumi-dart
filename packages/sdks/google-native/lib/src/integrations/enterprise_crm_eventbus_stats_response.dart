// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_stats_dimensions_response.dart';

/// Stats for the requested dimensions: QPS, duration, and error/warning rate
class const EnterpriseCrmEventbusStatsResponse({
  /// Dimensions that these stats have been aggregated on.
  required final pulumi.Input<EnterpriseCrmEventbusStatsDimensionsResponse>
  dimensions,

  /// Average duration in seconds.
  required final pulumi.Input<double> durationInSeconds,

  /// Average error rate.
  required final pulumi.Input<double> errorRate,

  /// Queries per second.
  required final pulumi.Input<double> qps,

  /// Average warning rate.
  required final pulumi.Input<double> warningRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusStatsDimensionsResponse,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'durationInSeconds': durationInSeconds,
      'errorRate': errorRate,
      'qps': qps,
      'warningRate': warningRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeObjectInput(
        map['dimensions'],
        EnterpriseCrmEventbusStatsDimensionsResponse.fromMap,
      ),
      durationInSeconds: pulumi.decodeInput(
        map['durationInSeconds'],
        pulumi.decodeNumber,
      ),
      errorRate: pulumi.decodeInput(map['errorRate'], pulumi.decodeNumber),
      qps: pulumi.decodeInput(map['qps'], pulumi.decodeNumber),
      warningRate: pulumi.decodeInput(map['warningRate'], pulumi.decodeNumber),
    );
  }
}
