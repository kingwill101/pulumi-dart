import 'package:pulumi/pulumi.dart' as pulumi;

/// Which authentication method Cassandra should use to authenticate clients. 'None' turns off authentication, so should not be used except in emergencies. 'Cassandra' is the default password based authentication. The default is 'Cassandra'.
enum AuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueCassandra("Cassandra"),
  valueLdap("Ldap");

  static AuthenticationMethod fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Cassandra" => .valueCassandra,
    "Ldap" => .valueLdap,
    _ => throw ArgumentError('Unknown AuthenticationMethod value: $value'),
  };
}
