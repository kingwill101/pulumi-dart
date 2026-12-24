import 'package:pulumi/pulumi.dart' as pulumi;

/// Source platform for the project
enum ProjectSourcePlatform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSQL("SQL"),
  valueMySQL("MySQL"),
  valuePostgreSql("PostgreSql"),
  valueMongoDb("MongoDb"),
  valueUnknown("Unknown");

  static ProjectSourcePlatform fromValue(String value) => switch (value) {
    "SQL" => .valueSQL,
    "MySQL" => .valueMySQL,
    "PostgreSql" => .valuePostgreSql,
    "MongoDb" => .valueMongoDb,
    "Unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown ProjectSourcePlatform value: $value'),
  };
}
