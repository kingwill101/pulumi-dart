// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_capacity_pool_snapshot_args_doc}
/// Arguments for getCapacityPoolSnapshot.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_capacity_pool_snapshot_args_doc}
class const GetCapacityPoolSnapshotArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the snapshot
  required final pulumi.Input<String> snapshotName,

  /// The name of the volume
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'snapshotName': snapshotName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      snapshotName: pulumi.decodeInput(
        map['snapshotName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
