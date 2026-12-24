import 'package:pulumi/pulumi.dart' as pulumi;

/// GroupId for the PrivateEndpointConnection - AzureBackup, AzureBackup_secondary or AzureSiteRecovery
enum VaultSubResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureBackup("AzureBackup"),
  valueAzureBackupSecondary("AzureBackup_secondary"),
  valueAzureSiteRecovery("AzureSiteRecovery");

  static VaultSubResourceType fromValue(String value) => switch (value) {
    "AzureBackup" => .valueAzureBackup,
    "AzureBackup_secondary" => .valueAzureBackupSecondary,
    "AzureSiteRecovery" => .valueAzureSiteRecovery,
    _ => throw ArgumentError('Unknown VaultSubResourceType value: $value'),
  };
}
