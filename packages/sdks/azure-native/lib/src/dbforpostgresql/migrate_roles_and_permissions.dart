import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if roles and permissions must be migrated.
enum MigrateRolesAndPermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static MigrateRolesAndPermissions fromValue(String value) => switch (value) {
    "True" => .true_,
    "False" => .false_,
    _ => throw ArgumentError(
      'Unknown MigrateRolesAndPermissions value: $value',
    ),
  };
}
