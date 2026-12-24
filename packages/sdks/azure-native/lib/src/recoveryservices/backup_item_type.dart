import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of backup items associated with this container.
enum BackupItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueVM("VM"),
  valueFileFolder("FileFolder"),
  valueAzureSqlDb("AzureSqlDb"),
  valueSQLDB("SQLDB"),
  valueExchange("Exchange"),
  valueSharepoint("Sharepoint"),
  valueVMwareVM("VMwareVM"),
  valueSystemState("SystemState"),
  valueClient("Client"),
  valueGenericDataSource("GenericDataSource"),
  valueSQLDataBase("SQLDataBase"),
  valueAzureFileShare("AzureFileShare"),
  valueSAPHanaDatabase("SAPHanaDatabase"),
  valueSAPAseDatabase("SAPAseDatabase"),
  valueSAPHanaDBInstance("SAPHanaDBInstance");

  static BackupItemType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "VM" => .valueVM,
    "FileFolder" => .valueFileFolder,
    "AzureSqlDb" => .valueAzureSqlDb,
    "SQLDB" => .valueSQLDB,
    "Exchange" => .valueExchange,
    "Sharepoint" => .valueSharepoint,
    "VMwareVM" => .valueVMwareVM,
    "SystemState" => .valueSystemState,
    "Client" => .valueClient,
    "GenericDataSource" => .valueGenericDataSource,
    "SQLDataBase" => .valueSQLDataBase,
    "AzureFileShare" => .valueAzureFileShare,
    "SAPHanaDatabase" => .valueSAPHanaDatabase,
    "SAPAseDatabase" => .valueSAPAseDatabase,
    "SAPHanaDBInstance" => .valueSAPHanaDBInstance,
    _ => throw ArgumentError('Unknown BackupItemType value: $value'),
  };
}
