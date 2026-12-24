// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_elastic_backup_args_doc}
/// Arguments for getElasticBackup.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_elastic_backup_args_doc}
class const GetElasticBackupArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The name of the ElasticBackup
  required final pulumi.Input<String> backupName,

  /// The name of the ElasticBackupVault
  required final pulumi.Input<String> backupVaultName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'backupName': backupName,
      'backupVaultName': backupVaultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      backupName: pulumi.decodeInput(map['backupName'], pulumi.decodeString),
      backupVaultName: pulumi.decodeInput(
        map['backupVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
