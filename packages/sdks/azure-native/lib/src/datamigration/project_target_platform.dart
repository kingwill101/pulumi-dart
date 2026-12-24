import 'package:pulumi/pulumi.dart' as pulumi;

/// Target platform for the project
enum ProjectTargetPlatform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSQLDB("SQLDB"),
  valueSQLMI("SQLMI"),
  valueAzureDbForMySql("AzureDbForMySql"),
  valueAzureDbForPostgreSql("AzureDbForPostgreSql"),
  valueMongoDb("MongoDb"),
  valueUnknown("Unknown");

  static ProjectTargetPlatform fromValue(String value) => switch (value) {
    "SQLDB" => .valueSQLDB,
    "SQLMI" => .valueSQLMI,
    "AzureDbForMySql" => .valueAzureDbForMySql,
    "AzureDbForPostgreSql" => .valueAzureDbForPostgreSql,
    "MongoDb" => .valueMongoDb,
    "Unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown ProjectTargetPlatform value: $value'),
  };
}
