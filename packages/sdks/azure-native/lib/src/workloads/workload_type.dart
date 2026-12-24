import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of workload for the backup management
enum WorkloadType(@override final String wireValue)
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

  static WorkloadType fromValue(String value) => switch (value) {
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
    _ => throw ArgumentError('Unknown WorkloadType value: $value'),
  };
}
