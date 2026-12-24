import 'package:pulumi/pulumi.dart' as pulumi;

/// The health status of the TPU node.
enum NodeHealthTpuV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  healthUnspecified("HEALTH_UNSPECIFIED"),
  healthy("HEALTHY"),
  deprecatedUnhealthy("DEPRECATED_UNHEALTHY"),
  timeout("TIMEOUT"),
  unhealthyTensorflow("UNHEALTHY_TENSORFLOW"),
  unhealthyMaintenance("UNHEALTHY_MAINTENANCE");

  static NodeHealthTpuV1alpha1 fromValue(String value) => switch (value) {
    "HEALTH_UNSPECIFIED" => .healthUnspecified,
    "HEALTHY" => .healthy,
    "DEPRECATED_UNHEALTHY" => .deprecatedUnhealthy,
    "TIMEOUT" => .timeout,
    "UNHEALTHY_TENSORFLOW" => .unhealthyTensorflow,
    "UNHEALTHY_MAINTENANCE" => .unhealthyMaintenance,
    _ => throw ArgumentError('Unknown NodeHealthTpuV1alpha1 value: $value'),
  };
}
