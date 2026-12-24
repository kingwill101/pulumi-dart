import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the integration.
enum ClusterTelemetryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  disabled("DISABLED"),
  enabled("ENABLED"),
  systemOnly("SYSTEM_ONLY");

  static ClusterTelemetryType fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "DISABLED" => .disabled,
    "ENABLED" => .enabled,
    "SYSTEM_ONLY" => .systemOnly,
    _ => throw ArgumentError('Unknown ClusterTelemetryType value: $value'),
  };
}
