import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of LDAP server for flexcache volume.
enum LdapServerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  activeDirectory("ActiveDirectory"),
  openLDAP("OpenLDAP");

  static LdapServerType fromValue(String value) => switch (value) {
    "ActiveDirectory" => .activeDirectory,
    "OpenLDAP" => .openLDAP,
    _ => throw ArgumentError('Unknown LdapServerType value: $value'),
  };
}
