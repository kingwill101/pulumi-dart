import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines autoscaling behaviour.
enum ClusterAutoscalingAutoscalingProfile(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  profileUnspecified("PROFILE_UNSPECIFIED"),
  optimizeUtilization("OPTIMIZE_UTILIZATION"),
  balanced("BALANCED");

  static ClusterAutoscalingAutoscalingProfile fromValue(String value) =>
      switch (value) {
        "PROFILE_UNSPECIFIED" => .profileUnspecified,
        "OPTIMIZE_UTILIZATION" => .optimizeUtilization,
        "BALANCED" => .balanced,
        _ => throw ArgumentError(
          'Unknown ClusterAutoscalingAutoscalingProfile value: $value',
        ),
      };
}
