import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines autoscaling behaviour.
enum ClusterAutoscalingAutoscalingProfileContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  profileUnspecified("PROFILE_UNSPECIFIED"),
  optimizeUtilization("OPTIMIZE_UTILIZATION"),
  balanced("BALANCED");

  static ClusterAutoscalingAutoscalingProfileContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "PROFILE_UNSPECIFIED" => .profileUnspecified,
    "OPTIMIZE_UTILIZATION" => .optimizeUtilization,
    "BALANCED" => .balanced,
    _ => throw ArgumentError(
      'Unknown ClusterAutoscalingAutoscalingProfileContainerV1beta1 value: $value',
    ),
  };
}
