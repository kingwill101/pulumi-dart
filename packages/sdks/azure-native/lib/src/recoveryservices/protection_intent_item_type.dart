import 'package:pulumi/pulumi.dart' as pulumi;

/// backup protectionIntent type.
enum ProtectionIntentItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueAzureResourceItem("AzureResourceItem"),
  valueRecoveryServiceVaultItem("RecoveryServiceVaultItem"),
  valueAzureWorkloadContainerAutoProtectionIntent(
    "AzureWorkloadContainerAutoProtectionIntent",
  ),
  valueAzureWorkloadAutoProtectionIntent("AzureWorkloadAutoProtectionIntent"),
  valueAzureWorkloadSQLAutoProtectionIntent(
    "AzureWorkloadSQLAutoProtectionIntent",
  );

  static ProtectionIntentItemType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "AzureResourceItem" => .valueAzureResourceItem,
    "RecoveryServiceVaultItem" => .valueRecoveryServiceVaultItem,
    "AzureWorkloadContainerAutoProtectionIntent" =>
      .valueAzureWorkloadContainerAutoProtectionIntent,
    "AzureWorkloadAutoProtectionIntent" =>
      .valueAzureWorkloadAutoProtectionIntent,
    "AzureWorkloadSQLAutoProtectionIntent" =>
      .valueAzureWorkloadSQLAutoProtectionIntent,
    _ => throw ArgumentError('Unknown ProtectionIntentItemType value: $value'),
  };
}
