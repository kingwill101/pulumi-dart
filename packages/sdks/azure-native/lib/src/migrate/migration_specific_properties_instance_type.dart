import 'package:pulumi/pulumi.dart' as pulumi;

/// Discriminator for migration specific properties.
enum MigrationSpecificPropertiesInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serverMigration("ServerMigration");

  static MigrationSpecificPropertiesInstanceType fromValue(String value) =>
      switch (value) {
        "ServerMigration" => .serverMigration,
        _ => throw ArgumentError(
          'Unknown MigrationSpecificPropertiesInstanceType value: $value',
        ),
      };
}
