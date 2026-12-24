import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the placement policy is enabled or disabled
enum PlacementPolicyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static PlacementPolicyState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown PlacementPolicyState value: $value'),
  };
}
