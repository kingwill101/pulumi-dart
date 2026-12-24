import 'package:pulumi/pulumi.dart' as pulumi;

/// Database type (e.g. SqlAzure / MySql).
enum DatabaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlAzure("SqlAzure"),
  mySql("MySql"),
  localMySql("LocalMySql"),
  postgreSql("PostgreSql");

  static DatabaseType fromValue(String value) => switch (value) {
    "SqlAzure" => .sqlAzure,
    "MySql" => .mySql,
    "LocalMySql" => .localMySql,
    "PostgreSql" => .postgreSql,
    _ => throw ArgumentError('Unknown DatabaseType value: $value'),
  };
}
