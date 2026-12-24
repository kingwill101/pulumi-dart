import 'package:pulumi/pulumi.dart' as pulumi;

/// The database engine.
enum DatabaseTypeEngineDatamigrationV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseEngineUnspecified("DATABASE_ENGINE_UNSPECIFIED"),
  mysql("MYSQL");

  static DatabaseTypeEngineDatamigrationV1beta1 fromValue(String value) =>
      switch (value) {
        "DATABASE_ENGINE_UNSPECIFIED" => .databaseEngineUnspecified,
        "MYSQL" => .mysql,
        _ => throw ArgumentError(
          'Unknown DatabaseTypeEngineDatamigrationV1beta1 value: $value',
        ),
      };
}
