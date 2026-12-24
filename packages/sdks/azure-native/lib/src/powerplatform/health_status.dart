import 'package:pulumi/pulumi.dart' as pulumi;

/// The health status of the resource.
enum HealthStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  undetermined("Undetermined"),
  healthy("Healthy"),
  warning("Warning"),
  unhealthy("Unhealthy");

  static HealthStatus fromValue(String value) => switch (value) {
    "Undetermined" => .undetermined,
    "Healthy" => .healthy,
    "Warning" => .warning,
    "Unhealthy" => .unhealthy,
    _ => throw ArgumentError('Unknown HealthStatus value: $value'),
  };
}
