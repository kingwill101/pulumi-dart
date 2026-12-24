import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The dialect of the Cloud Spanner Database.
enum DatabaseDatabaseDialect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseDialectUnspecified("DATABASE_DIALECT_UNSPECIFIED"),
  googleStandardSql("GOOGLE_STANDARD_SQL"),
  postgresql("POSTGRESQL");

  static DatabaseDatabaseDialect fromValue(String value) => switch (value) {
    "DATABASE_DIALECT_UNSPECIFIED" => .databaseDialectUnspecified,
    "GOOGLE_STANDARD_SQL" => .googleStandardSql,
    "POSTGRESQL" => .postgresql,
    _ => throw ArgumentError('Unknown DatabaseDatabaseDialect value: $value'),
  };
}
