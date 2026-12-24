import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether LDAP is enabled or not for flexcache volume.
enum LdapState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static LdapState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown LdapState value: $value'),
  };
}
