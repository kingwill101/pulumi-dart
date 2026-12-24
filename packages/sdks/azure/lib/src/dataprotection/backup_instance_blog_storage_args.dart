// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_backup_instance_blog_storage_backup_instance_blog_storage_args_doc}
/// The set of arguments for BackupInstanceBlogStorage.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_instance_blog_storage_backup_instance_blog_storage_args_doc}
class const BackupInstanceBlogStorageArgs({
  /// The ID of the Backup Policy.
  required final pulumi.Input<String> backupPolicyId,

  /// The location of the source Storage Account. Changing this forces a new Backup Instance Blob Storage to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance Blob Storage. Changing this forces a new Backup Instance Blob Storage to be created.
  final pulumi.Input<String?>? name,

  /// The list of the container names of the source Storage Account.
  ///
  /// &gt; **Note:** The `storageAccountContainerNames` should be specified in the vaulted backup policy/operational and vaulted hybrid backup policy. Removing the `storageAccountContainerNames` will force a new resource to be created since it can't be removed once specified.
  final pulumi.Input<List<String>?>? storageAccountContainerNames,

  /// The ID of the source Storage Account. Changing this forces a new Backup Instance Blob Storage to be created.
  required final pulumi.Input<String> storageAccountId,

  /// The ID of the Backup Vault within which the Backup Instance Blob Storage should exist. Changing this forces a new Backup Instance Blob Storage to be created.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': backupPolicyId,
      'location': ?location,
      'name': ?name,
      'storageAccountContainerNames': ?storageAccountContainerNames,
      'storageAccountId': storageAccountId,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountContainerNames: pulumi.decodeOptionalInput(
        map['storageAccountContainerNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
