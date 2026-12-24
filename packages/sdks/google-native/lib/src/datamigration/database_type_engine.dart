import 'package:pulumi/pulumi.dart' as pulumi;

/// The database engine.
enum DatabaseTypeEngine(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseEngineUnspecified("DATABASE_ENGINE_UNSPECIFIED"),
  mysql("MYSQL"),
  postgresql("POSTGRESQL"),
  oracle("ORACLE");

  static DatabaseTypeEngine fromValue(String value) => switch (value) {
    "DATABASE_ENGINE_UNSPECIFIED" => .databaseEngineUnspecified,
    "MYSQL" => .mysql,
    "POSTGRESQL" => .postgresql,
    "ORACLE" => .oracle,
    _ => throw ArgumentError('Unknown DatabaseTypeEngine value: $value'),
  };
}
