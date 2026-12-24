import 'package:pulumi/pulumi.dart' as pulumi;

enum RoleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("user"),
  admin("admin");

  static RoleType fromValue(String value) => switch (value) {
    "user" => .user,
    "admin" => .admin,
    _ => throw ArgumentError('Unknown RoleType value: $value'),
  };
}
