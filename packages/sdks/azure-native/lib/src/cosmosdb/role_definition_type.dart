import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the Role Definition was built-in or user created.
enum RoleDefinitionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBuiltInRole("BuiltInRole"),
  valueCustomRole("CustomRole");

  static RoleDefinitionType fromValue(String value) => switch (value) {
    "BuiltInRole" => .valueBuiltInRole,
    "CustomRole" => .valueCustomRole,
    _ => throw ArgumentError('Unknown RoleDefinitionType value: $value'),
  };
}
