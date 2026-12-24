import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the Arc agents on the be upgraded automatically to the latest version. Defaults to Enabled.
enum AutoUpgradeOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static AutoUpgradeOptions fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown AutoUpgradeOptions value: $value'),
  };
}
