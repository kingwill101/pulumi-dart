import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not SyncKerberosPasswords is enabled or disabled.
enum SyncKerberosPasswords(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SyncKerberosPasswords fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SyncKerberosPasswords value: $value'),
  };
}
