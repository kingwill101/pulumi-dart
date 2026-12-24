import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the database.
enum DatabaseDumpDatabaseTypeMetastoreV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseTypeUnspecified("DATABASE_TYPE_UNSPECIFIED"),
  mysql("MYSQL");

  static DatabaseDumpDatabaseTypeMetastoreV1beta fromValue(String value) =>
      switch (value) {
        "DATABASE_TYPE_UNSPECIFIED" => .databaseTypeUnspecified,
        "MYSQL" => .mysql,
        _ => throw ArgumentError(
          'Unknown DatabaseDumpDatabaseTypeMetastoreV1beta value: $value',
        ),
      };
}
