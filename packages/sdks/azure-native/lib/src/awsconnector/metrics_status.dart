import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the replication metrics are enabled.
enum MetricsStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static MetricsStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown MetricsStatus value: $value'),
  };
}
