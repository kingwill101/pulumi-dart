import 'package:pulumi/pulumi.dart' as pulumi;

/// The database engine type and version.
enum CloudSqlSettingsDatabaseVersionDatamigrationV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sqlDatabaseVersionUnspecified("SQL_DATABASE_VERSION_UNSPECIFIED"),
  mysql56("MYSQL_5_6"),
  mysql57("MYSQL_5_7"),
  mysql80("MYSQL_8_0");

  static CloudSqlSettingsDatabaseVersionDatamigrationV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "SQL_DATABASE_VERSION_UNSPECIFIED" => .sqlDatabaseVersionUnspecified,
    "MYSQL_5_6" => .mysql56,
    "MYSQL_5_7" => .mysql57,
    "MYSQL_8_0" => .mysql80,
    _ => throw ArgumentError(
      'Unknown CloudSqlSettingsDatabaseVersionDatamigrationV1beta1 value: $value',
    ),
  };
}
