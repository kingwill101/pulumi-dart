import 'package:pulumi/pulumi.dart' as pulumi;

/// Supported option for a migration.
enum MigrationOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  validate("Validate"),
  migrate("Migrate"),
  validateAndMigrate("ValidateAndMigrate");

  static MigrationOption fromValue(String value) => switch (value) {
    "Validate" => .validate,
    "Migrate" => .migrate,
    "ValidateAndMigrate" => .validateAndMigrate,
    _ => throw ArgumentError('Unknown MigrationOption value: $value'),
  };
}
