// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupInstanceDataLakeStorage resources.
class const BackupInstanceDataLakeStorageState({
  /// The ID of the Backup Policy.
  final pulumi.Input<String?>? backupPolicyDataLakeStorageId,

  /// The ID of the Backup Vault within which the Backup Instance Data Lake Storage should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dataProtectionBackupVaultId,

  /// The location of the source Storage Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance Data Lake Storage. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The protection state of the Backup Instance Data Lake Storage.
  final pulumi.Input<String?>? protectionState,

  /// The ID of the source Storage Account. The Storage Account must have Hierarchical Namespace enabled. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountId,

  /// The names of the storage containers of the source Storage Account.
  final pulumi.Input<List<String>?>? storageContainerNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyDataLakeStorageId': ?backupPolicyDataLakeStorageId,
      'dataProtectionBackupVaultId': ?dataProtectionBackupVaultId,
      'location': ?location,
      'name': ?name,
      'protectionState': ?protectionState,
      'storageAccountId': ?storageAccountId,
      'storageContainerNames': ?storageContainerNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyDataLakeStorageId: pulumi.decodeOptionalInput(
        map['backupPolicyDataLakeStorageId'],
        pulumi.decodeString,
      ),
      dataProtectionBackupVaultId: pulumi.decodeOptionalInput(
        map['dataProtectionBackupVaultId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageContainerNames: pulumi.decodeOptionalInput(
        map['storageContainerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
