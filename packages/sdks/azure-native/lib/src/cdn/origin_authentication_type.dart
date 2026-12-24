import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the authentication for the origin.
enum OriginAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedIdentity("SystemAssignedIdentity"),
  userAssignedIdentity("UserAssignedIdentity");

  static OriginAuthenticationType fromValue(String value) => switch (value) {
    "SystemAssignedIdentity" => .systemAssignedIdentity,
    "UserAssignedIdentity" => .userAssignedIdentity,
    _ => throw ArgumentError('Unknown OriginAuthenticationType value: $value'),
  };
}
