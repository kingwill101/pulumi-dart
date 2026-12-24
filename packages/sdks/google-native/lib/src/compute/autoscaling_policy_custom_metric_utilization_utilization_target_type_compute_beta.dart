import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how target utilization value is expressed for a Stackdriver Monitoring metric. Either GAUGE, DELTA_PER_SECOND, or DELTA_PER_MINUTE.
enum AutoscalingPolicyCustomMetricUtilizationUtilizationTargetTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  deltaPerMinute("DELTA_PER_MINUTE"),
  deltaPerSecond("DELTA_PER_SECOND"),
  gauge("GAUGE");

  static AutoscalingPolicyCustomMetricUtilizationUtilizationTargetTypeComputeBeta
  fromValue(String value) => switch (value) {
    "DELTA_PER_MINUTE" => .deltaPerMinute,
    "DELTA_PER_SECOND" => .deltaPerSecond,
    "GAUGE" => .gauge,
    _ => throw ArgumentError(
      'Unknown AutoscalingPolicyCustomMetricUtilizationUtilizationTargetTypeComputeBeta value: $value',
    ),
  };
}
