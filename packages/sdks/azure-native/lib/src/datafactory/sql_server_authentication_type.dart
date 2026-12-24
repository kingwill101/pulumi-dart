import 'package:pulumi/pulumi.dart' as pulumi;

/// The type used for authentication. Type: string.
enum SqlServerAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sQL("SQL"),
  windows("Windows"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity");

  static SqlServerAuthenticationType fromValue(String value) => switch (value) {
    "SQL" => .sQL,
    "Windows" => .windows,
    "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
    _ => throw ArgumentError(
      'Unknown SqlServerAuthenticationType value: $value',
    ),
  };
}
