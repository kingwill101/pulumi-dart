import 'package:pulumi/pulumi.dart' as pulumi;

/// When enabled, the cluster is deployed into the configured subnet, when disabled it will be removed from the subnet.
enum VnetState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static VnetState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown VnetState value: $value'),
  };
}
