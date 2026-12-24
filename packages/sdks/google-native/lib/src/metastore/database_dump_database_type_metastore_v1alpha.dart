import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the database.
enum DatabaseDumpDatabaseTypeMetastoreV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseTypeUnspecified("DATABASE_TYPE_UNSPECIFIED"),
  mysql("MYSQL");

  static DatabaseDumpDatabaseTypeMetastoreV1alpha fromValue(String value) =>
      switch (value) {
        "DATABASE_TYPE_UNSPECIFIED" => .databaseTypeUnspecified,
        "MYSQL" => .mysql,
        _ => throw ArgumentError(
          'Unknown DatabaseDumpDatabaseTypeMetastoreV1alpha value: $value',
        ),
      };
}
