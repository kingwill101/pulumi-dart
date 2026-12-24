import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether predictive autoscaling based on CPU metric is enabled. Valid values are: * NONE (default). No predictive method is used. The autoscaler scales the group to meet current demand based on real-time metrics. * OPTIMIZE_AVAILABILITY. Predictive autoscaling improves availability by monitoring daily and weekly load patterns and scaling out ahead of anticipated demand.
enum AutoscalingPolicyCpuUtilizationPredictiveMethod(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  none("NONE"),
  optimizeAvailability("OPTIMIZE_AVAILABILITY"),
  predictiveMethodUnspecified("PREDICTIVE_METHOD_UNSPECIFIED"),
  standard("STANDARD");

  static AutoscalingPolicyCpuUtilizationPredictiveMethod fromValue(
    String value,
  ) => switch (value) {
    "NONE" => .none,
    "OPTIMIZE_AVAILABILITY" => .optimizeAvailability,
    "PREDICTIVE_METHOD_UNSPECIFIED" => .predictiveMethodUnspecified,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown AutoscalingPolicyCpuUtilizationPredictiveMethod value: $value',
    ),
  };
}
