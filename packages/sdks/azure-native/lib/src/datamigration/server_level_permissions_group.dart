import 'package:pulumi/pulumi.dart' as pulumi;

/// Permission group for validations
enum ServerLevelPermissionsGroup(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueMigrationFromSqlServerToAzureDB("MigrationFromSqlServerToAzureDB"),
  valueMigrationFromSqlServerToAzureMI("MigrationFromSqlServerToAzureMI"),
  valueMigrationFromMySQLToAzureDBForMySQL(
    "MigrationFromMySQLToAzureDBForMySQL",
  ),
  valueMigrationFromSqlServerToAzureVM("MigrationFromSqlServerToAzureVM");

  static ServerLevelPermissionsGroup fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "MigrationFromSqlServerToAzureDB" => .valueMigrationFromSqlServerToAzureDB,
    "MigrationFromSqlServerToAzureMI" => .valueMigrationFromSqlServerToAzureMI,
    "MigrationFromMySQLToAzureDBForMySQL" =>
      .valueMigrationFromMySQLToAzureDBForMySQL,
    "MigrationFromSqlServerToAzureVM" => .valueMigrationFromSqlServerToAzureVM,
    _ => throw ArgumentError(
      'Unknown ServerLevelPermissionsGroup value: $value',
    ),
  };
}
