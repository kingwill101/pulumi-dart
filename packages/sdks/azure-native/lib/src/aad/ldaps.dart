import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not Secure LDAP is enabled or disabled.
enum Ldaps(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static Ldaps fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown Ldaps value: $value'),
  };
}
