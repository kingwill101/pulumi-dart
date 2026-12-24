import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Various policies for how to persist the test execution info including execution info, execution export info, execution metadata index and execution param index..
enum TestCaseDatabasePersistencePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databasePersistencePolicyUnspecified(
    "DATABASE_PERSISTENCE_POLICY_UNSPECIFIED",
  ),
  databasePersistenceDisabled("DATABASE_PERSISTENCE_DISABLED"),
  databasePersistenceAsync("DATABASE_PERSISTENCE_ASYNC");

  static TestCaseDatabasePersistencePolicy fromValue(String value) =>
      switch (value) {
        "DATABASE_PERSISTENCE_POLICY_UNSPECIFIED" =>
          .databasePersistencePolicyUnspecified,
        "DATABASE_PERSISTENCE_DISABLED" => .databasePersistenceDisabled,
        "DATABASE_PERSISTENCE_ASYNC" => .databasePersistenceAsync,
        _ => throw ArgumentError(
          'Unknown TestCaseDatabasePersistencePolicy value: $value',
        ),
      };
}
