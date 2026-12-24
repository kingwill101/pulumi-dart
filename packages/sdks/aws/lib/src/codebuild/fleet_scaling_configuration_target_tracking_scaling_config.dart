// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetScalingConfigurationTargetTrackingScalingConfig({
  /// Metric type to determine auto-scaling. Valid value: `FLEET_UTILIZATION_RATE`.
  final pulumi.Input<String?>? metricType,

  /// Value of metricType when to start scaling.
  final pulumi.Input<double?>? targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricType': ?metricType,
      'targetValue': ?targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricType: pulumi.decodeOptionalInput(
        map['metricType'],
        pulumi.decodeString,
      ),
      targetValue: pulumi.decodeOptionalInput(
        map['targetValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}
