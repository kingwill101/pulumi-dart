import 'package:pulumi/pulumi.dart' as pulumi;

/// Task Scope
enum TaskScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  wave("Wave"),
  migrationEntity("MigrationEntity"),
  migrationEntityGroup("MigrationEntityGroup");

  static TaskScope fromValue(String value) => switch (value) {
    "Wave" => .wave,
    "MigrationEntity" => .migrationEntity,
    "MigrationEntityGroup" => .migrationEntityGroup,
    _ => throw ArgumentError('Unknown TaskScope value: $value'),
  };
}
