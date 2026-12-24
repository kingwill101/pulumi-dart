import 'package:pulumi/pulumi.dart' as pulumi;

/// A flag to determine whether or not LdapSigning is enabled or disabled.
enum LdapSigning(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static LdapSigning fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown LdapSigning value: $value'),
  };
}
