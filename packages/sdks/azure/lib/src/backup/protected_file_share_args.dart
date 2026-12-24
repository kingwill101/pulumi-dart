// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backup_protected_file_share_protected_file_share_args_doc}
/// The set of arguments for ProtectedFileShare.
/// {@endtemplate}
/// {@macro pulumi_backup_protected_file_share_protected_file_share_args_doc}
class const ProtectedFileShareArgs({
  /// Specifies the ID of the backup policy to use. The policy must be an Azure File Share backup policy. Other types are not supported.
  required final pulumi.Input<String> backupPolicyId,

  /// Specifies the name of the Recovery Services Vault to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// The name of the resource group in which to create the Azure Backup Protected File Share. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the name of the file share to backup. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceFileShareName,

  /// Specifies the ID of the storage account of the file share to backup. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The storage account must already be registered with the recovery vault in order to backup shares within the account. You can use the `azure.backup.ContainerStorageAccount` resource or the [Register-AzRecoveryServicesBackupContainer PowerShell cmdlet](https://docs.microsoft.com/powershell/module/az.recoveryservices/register-azrecoveryservicesbackupcontainer?view=azps-3.2.0) to register a storage account with a vault. When using the `azure.backup.ContainerStorageAccount` resource to register, you can use `dependsOn` to explicitly declare the dependency. It will make sure that the registration is completed before creating the `azure.backup.ProtectedFileShare` resource.
  required final pulumi.Input<String> sourceStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': backupPolicyId,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
      'sourceFileShareName': sourceFileShareName,
      'sourceStorageAccountId': sourceStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceFileShareName: pulumi.decodeInput(
        map['sourceFileShareName'],
        pulumi.decodeString,
      ),
      sourceStorageAccountId: pulumi.decodeInput(
        map['sourceStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
