import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication mechanism used to connect to the Presto server.
enum PrestoAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  lDAP("LDAP");

  static PrestoAuthenticationType fromValue(String value) => switch (value) {
    "Anonymous" => .anonymous,
    "LDAP" => .lDAP,
    _ => throw ArgumentError('Unknown PrestoAuthenticationType value: $value'),
  };
}
