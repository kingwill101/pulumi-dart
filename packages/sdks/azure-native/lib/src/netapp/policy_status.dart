import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures if the snapshot policy is enabled on the volumes connected to the policy.
enum PolicyStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static PolicyStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown PolicyStatus value: $value'),
  };
}
