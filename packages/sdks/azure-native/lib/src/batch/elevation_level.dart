import 'package:pulumi/pulumi.dart' as pulumi;

/// nonAdmin - The auto user is a standard user without elevated access. admin - The auto user is a user with elevated access and operates with full Administrator permissions. The default value is nonAdmin.
enum ElevationLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nonAdmin("NonAdmin"),
  admin("Admin");

  static ElevationLevel fromValue(String value) => switch (value) {
    "NonAdmin" => .nonAdmin,
    "Admin" => .admin,
    _ => throw ArgumentError('Unknown ElevationLevel value: $value'),
  };
}
