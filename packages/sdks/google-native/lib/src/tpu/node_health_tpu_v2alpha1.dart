import 'package:pulumi/pulumi.dart' as pulumi;

/// The health status of the TPU node.
enum NodeHealthTpuV2alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  healthUnspecified("HEALTH_UNSPECIFIED"),
  healthy("HEALTHY"),
  timeout("TIMEOUT"),
  unhealthyTensorflow("UNHEALTHY_TENSORFLOW"),
  unhealthyMaintenance("UNHEALTHY_MAINTENANCE");

  static NodeHealthTpuV2alpha1 fromValue(String value) => switch (value) {
    "HEALTH_UNSPECIFIED" => .healthUnspecified,
    "HEALTHY" => .healthy,
    "TIMEOUT" => .timeout,
    "UNHEALTHY_TENSORFLOW" => .unhealthyTensorflow,
    "UNHEALTHY_MAINTENANCE" => .unhealthyMaintenance,
    _ => throw ArgumentError('Unknown NodeHealthTpuV2alpha1 value: $value'),
  };
}
