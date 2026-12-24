import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the geo backup policy.
enum GeoBackupPolicyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static GeoBackupPolicyState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown GeoBackupPolicyState value: $value'),
  };
}
