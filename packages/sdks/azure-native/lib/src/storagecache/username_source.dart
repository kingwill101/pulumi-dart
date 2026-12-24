import 'package:pulumi/pulumi.dart' as pulumi;

/// This setting determines how the cache gets username and group names for clients.
enum UsernameSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAD("AD"),
  valueLDAP("LDAP"),
  valueFile("File"),
  valueNone("None");

  static UsernameSource fromValue(String value) => switch (value) {
    "AD" => .valueAD,
    "LDAP" => .valueLDAP,
    "File" => .valueFile,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown UsernameSource value: $value'),
  };
}
