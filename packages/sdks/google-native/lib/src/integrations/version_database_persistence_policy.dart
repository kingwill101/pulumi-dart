import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Flag to disable database persistence for execution data, including event execution info, execution export info, execution metadata index and execution param index.
enum VersionDatabasePersistencePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databasePersistencePolicyUnspecified(
    "DATABASE_PERSISTENCE_POLICY_UNSPECIFIED",
  ),
  databasePersistenceDisabled("DATABASE_PERSISTENCE_DISABLED"),
  databasePersistenceAsync("DATABASE_PERSISTENCE_ASYNC");

  static VersionDatabasePersistencePolicy fromValue(String value) =>
      switch (value) {
        "DATABASE_PERSISTENCE_POLICY_UNSPECIFIED" =>
          .databasePersistencePolicyUnspecified,
        "DATABASE_PERSISTENCE_DISABLED" => .databasePersistenceDisabled,
        "DATABASE_PERSISTENCE_ASYNC" => .databasePersistenceAsync,
        _ => throw ArgumentError(
          'Unknown VersionDatabasePersistencePolicy value: $value',
        ),
      };
}
