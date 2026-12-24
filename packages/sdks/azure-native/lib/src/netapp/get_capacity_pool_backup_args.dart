// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_capacity_pool_backup_args_doc}
/// Arguments for getCapacityPoolBackup.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_capacity_pool_backup_args_doc}
class const GetCapacityPoolBackupArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The name of the backup
  required final pulumi.Input<String> backupName,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the volume
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'backupName': backupName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      backupName: pulumi.decodeInput(map['backupName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
