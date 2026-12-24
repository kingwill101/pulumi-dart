// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScalingPlanScalingInstructionTargetTrackingConfigurationCustomizedScalingMetricSpecification({
  /// Dimensions of the metric.
  final pulumi.Input<Map<String, String>?>? dimensions,

  /// Name of the metric.
  required final pulumi.Input<String> metricName,

  /// Namespace of the metric.
  required final pulumi.Input<String> namespace,

  /// Statistic of the metric. Valid values: `Average`, `Maximum`, `Minimum`, `SampleCount`, `Sum`.
  required final pulumi.Input<String> statistic,

  /// Unit of the metric.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions': ?dimensions,
      'metricName': metricName,
      'namespace': namespace,
      'statistic': statistic,
      'unit': ?unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      statistic: pulumi.decodeInput(map['statistic'], pulumi.decodeString),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
