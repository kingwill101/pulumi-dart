import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of backup management for the backed up item.
enum BackupManagementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueAzureIaasVM("AzureIaasVM"),
  valueMAB("MAB"),
  valueDPM("DPM"),
  valueAzureBackupServer("AzureBackupServer"),
  valueAzureSql("AzureSql"),
  valueAzureStorage("AzureStorage"),
  valueAzureWorkload("AzureWorkload"),
  valueDefaultBackup("DefaultBackup");

  static BackupManagementType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "AzureIaasVM" => .valueAzureIaasVM,
    "MAB" => .valueMAB,
    "DPM" => .valueDPM,
    "AzureBackupServer" => .valueAzureBackupServer,
    "AzureSql" => .valueAzureSql,
    "AzureStorage" => .valueAzureStorage,
    "AzureWorkload" => .valueAzureWorkload,
    "DefaultBackup" => .valueDefaultBackup,
    _ => throw ArgumentError('Unknown BackupManagementType value: $value'),
  };
}
