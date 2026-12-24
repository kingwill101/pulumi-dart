import 'package:pulumi/pulumi.dart' as pulumi;

/// Enumeration of identity types, from the perspective of management.
enum IdentityManagementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  system("System"),
  user("User"),
  none("None");

  static IdentityManagementType fromValue(String value) => switch (value) {
    "System" => .system,
    "User" => .user,
    "None" => .none,
    _ => throw ArgumentError('Unknown IdentityManagementType value: $value'),
  };
}
