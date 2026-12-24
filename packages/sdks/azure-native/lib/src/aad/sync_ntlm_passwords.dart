import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not SyncNtlmPasswords is enabled or disabled.
enum SyncNtlmPasswords(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SyncNtlmPasswords fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SyncNtlmPasswords value: $value'),
  };
}
