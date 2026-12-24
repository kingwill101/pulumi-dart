// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_stats_dimensions.dart';

/// Stats for the requested dimensions: QPS, duration, and error/warning rate
class const EnterpriseCrmEventbusStats({
  /// Dimensions that these stats have been aggregated on.
  final pulumi.Input<EnterpriseCrmEventbusStatsDimensions?>? dimensions,

  /// Average duration in seconds.
  final pulumi.Input<double?>? durationInSeconds,

  /// Average error rate.
  final pulumi.Input<double?>? errorRate,

  /// Queries per second.
  final pulumi.Input<double?>? qps,

  /// Average warning rate.
  final pulumi.Input<double?>? warningRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusStatsDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'durationInSeconds': ?durationInSeconds,
      'errorRate': ?errorRate,
      'qps': ?qps,
      'warningRate': ?warningRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        EnterpriseCrmEventbusStatsDimensions.fromMap,
      ),
      durationInSeconds: pulumi.decodeOptionalInput(
        map['durationInSeconds'],
        pulumi.decodeNumber,
      ),
      errorRate: pulumi.decodeOptionalInput(
        map['errorRate'],
        pulumi.decodeNumber,
      ),
      qps: pulumi.decodeOptionalInput(map['qps'], pulumi.decodeNumber),
      warningRate: pulumi.decodeOptionalInput(
        map['warningRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
