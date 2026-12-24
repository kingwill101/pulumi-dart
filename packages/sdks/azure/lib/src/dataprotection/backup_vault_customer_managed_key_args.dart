// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_backup_vault_customer_managed_key_backup_vault_customer_managed_key_args_doc}
/// The set of arguments for BackupVaultCustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_vault_customer_managed_key_backup_vault_customer_managed_key_args_doc}
class const BackupVaultCustomerManagedKeyArgs({
  /// The ID of the Backup Vault. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataProtectionBackupVaultId,

  /// The ID of the Key Vault Key which should be used to Encrypt the data in this Backup Vault.
  required final pulumi.Input<String> keyVaultKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataProtectionBackupVaultId': dataProtectionBackupVaultId,
      'keyVaultKeyId': keyVaultKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataProtectionBackupVaultId: pulumi.decodeInput(
        map['dataProtectionBackupVaultId'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
