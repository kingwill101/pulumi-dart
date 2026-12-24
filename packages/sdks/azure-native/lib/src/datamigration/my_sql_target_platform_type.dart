import 'package:pulumi/pulumi.dart' as pulumi;

/// Target Platform for the migration
enum MySqlTargetPlatformType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSqlServer("SqlServer"),
  valueAzureDbForMySQL("AzureDbForMySQL");

  static MySqlTargetPlatformType fromValue(String value) => switch (value) {
    "SqlServer" => .valueSqlServer,
    "AzureDbForMySQL" => .valueAzureDbForMySQL,
    _ => throw ArgumentError('Unknown MySqlTargetPlatformType value: $value'),
  };
}
