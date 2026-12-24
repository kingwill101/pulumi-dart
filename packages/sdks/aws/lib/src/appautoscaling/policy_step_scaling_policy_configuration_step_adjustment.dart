// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyStepScalingPolicyConfigurationStepAdjustment({
  /// Lower bound for the difference between the alarm threshold and the CloudWatch metric. Without a value, AWS treats this bound as negative infinity.
  final pulumi.Input<String?>? metricIntervalLowerBound,

  /// Upper bound for the difference between the alarm threshold and the CloudWatch metric. Without a value, AWS treats this bound as infinity. The upper bound must be greater than the lower bound.
  final pulumi.Input<String?>? metricIntervalUpperBound,

  /// Number of members by which to scale, when the adjustment bounds are breached. A positive value scales up. A negative value scales down.
  required final pulumi.Input<int> scalingAdjustment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricIntervalLowerBound': ?metricIntervalLowerBound,
      'metricIntervalUpperBound': ?metricIntervalUpperBound,
      'scalingAdjustment': scalingAdjustment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricIntervalLowerBound: pulumi.decodeOptionalInput(
        map['metricIntervalLowerBound'],
        pulumi.decodeString,
      ),
      metricIntervalUpperBound: pulumi.decodeOptionalInput(
        map['metricIntervalUpperBound'],
        pulumi.decodeString,
      ),
      scalingAdjustment: pulumi.decodeInput(
        map['scalingAdjustment'],
        pulumi.decodeInt,
      ),
    );
  }
}
