// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapacityProviderCapacityProviderScalingConfigScalingPolicy({
  /// Predefined metric type for the scaling policy. Valid values are `"LambdaCapacityProviderAverageCPUUtilization"`.
  required final pulumi.Input<String> predefinedMetricType,

  /// Target value for the scaling policy.
  required final pulumi.Input<double> targetValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedMetricType': predefinedMetricType,
      'targetValue': targetValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedMetricType: pulumi.decodeInput(
        map['predefinedMetricType'],
        pulumi.decodeString,
      ),
      targetValue: pulumi.decodeInput(map['targetValue'], pulumi.decodeNumber),
    );
  }
}
