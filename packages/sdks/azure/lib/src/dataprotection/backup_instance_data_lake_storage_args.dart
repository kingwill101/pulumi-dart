// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_backup_instance_data_lake_storage_backup_instance_data_lake_storage_args_doc}
/// The set of arguments for BackupInstanceDataLakeStorage.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_instance_data_lake_storage_backup_instance_data_lake_storage_args_doc}
class const BackupInstanceDataLakeStorageArgs({
  /// The ID of the Backup Policy.
  required final pulumi.Input<String> backupPolicyDataLakeStorageId,

  /// The ID of the Backup Vault within which the Backup Instance Data Lake Storage should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataProtectionBackupVaultId,

  /// The location of the source Storage Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance Data Lake Storage. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the source Storage Account. The Storage Account must have Hierarchical Namespace enabled. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,

  /// The names of the storage containers of the source Storage Account.
  required final pulumi.Input<List<String>> storageContainerNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyDataLakeStorageId': backupPolicyDataLakeStorageId,
      'dataProtectionBackupVaultId': dataProtectionBackupVaultId,
      'location': ?location,
      'name': ?name,
      'storageAccountId': storageAccountId,
      'storageContainerNames': storageContainerNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyDataLakeStorageId: pulumi.decodeInput(
        map['backupPolicyDataLakeStorageId'],
        pulumi.decodeString,
      ),
      dataProtectionBackupVaultId: pulumi.decodeInput(
        map['dataProtectionBackupVaultId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageContainerNames: pulumi.decodeInput(
        map['storageContainerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
