import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not SyncOnPremPasswords is enabled or disabled.
enum SyncOnPremPasswords(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SyncOnPremPasswords fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SyncOnPremPasswords value: $value'),
  };
}
