import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The database type that the Metastore service stores its data.
enum ServiceDatabaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseTypeUnspecified("DATABASE_TYPE_UNSPECIFIED"),
  mysql("MYSQL"),
  spanner("SPANNER");

  static ServiceDatabaseType fromValue(String value) => switch (value) {
    "DATABASE_TYPE_UNSPECIFIED" => .databaseTypeUnspecified,
    "MYSQL" => .mysql,
    "SPANNER" => .spanner,
    _ => throw ArgumentError('Unknown ServiceDatabaseType value: $value'),
  };
}
