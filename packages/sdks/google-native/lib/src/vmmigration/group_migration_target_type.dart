import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The target type of this group.
enum GroupMigrationTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  migrationTargetTypeUnspecified("MIGRATION_TARGET_TYPE_UNSPECIFIED"),
  migrationTargetTypeGce("MIGRATION_TARGET_TYPE_GCE"),
  migrationTargetTypeDisks("MIGRATION_TARGET_TYPE_DISKS");

  static GroupMigrationTargetType fromValue(String value) => switch (value) {
    "MIGRATION_TARGET_TYPE_UNSPECIFIED" => .migrationTargetTypeUnspecified,
    "MIGRATION_TARGET_TYPE_GCE" => .migrationTargetTypeGce,
    "MIGRATION_TARGET_TYPE_DISKS" => .migrationTargetTypeDisks,
    _ => throw ArgumentError('Unknown GroupMigrationTargetType value: $value'),
  };
}
