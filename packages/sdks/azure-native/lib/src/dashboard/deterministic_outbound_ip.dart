import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether a Grafana instance uses deterministic outbound IPs.
enum DeterministicOutboundIP(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static DeterministicOutboundIP fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "Enabled" => .valueEnabled,
    _ => throw ArgumentError('Unknown DeterministicOutboundIP value: $value'),
  };
}
