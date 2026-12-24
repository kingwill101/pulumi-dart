// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFleetScalingConfigurationTargetTrackingScalingConfig({
  /// The metric type to determine auto-scaling.
  required final pulumi.Input<String> metricType,

  /// The value of metricType when to start scaling.
  required final pulumi.Input<double> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricType': metricType,
      'targetValue': targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricType: pulumi.decodeInput(map['metricType'], pulumi.decodeString),
      targetValue: pulumi.decodeInput(map['targetValue'], pulumi.decodeNumber),
    );
  }
}
