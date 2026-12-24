import 'package:pulumi/pulumi.dart' as pulumi;

/// predefined_role is the Kubernetes default role to use
enum RolePredefinedRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  admin("ADMIN"),
  edit("EDIT"),
  view("VIEW"),
  anthosSupport("ANTHOS_SUPPORT");

  static RolePredefinedRole fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "ADMIN" => .admin,
    "EDIT" => .edit,
    "VIEW" => .view,
    "ANTHOS_SUPPORT" => .anthosSupport,
    _ => throw ArgumentError('Unknown RolePredefinedRole value: $value'),
  };
}
