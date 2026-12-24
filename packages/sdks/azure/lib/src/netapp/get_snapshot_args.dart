// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_snapshot_get_snapshot_args_doc}
/// Arguments for getSnapshot.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_snapshot_get_snapshot_args_doc}
class const GetSnapshotArgs({
  /// The name of the NetApp Account where the NetApp Pool exists.
  required final pulumi.Input<String> accountName,

  /// The name of the NetApp Snapshot.
  required final pulumi.Input<String> name,

  /// The name of the NetApp Pool where the NetApp Volume exists.
  required final pulumi.Input<String> poolName,

  /// The Name of the Resource Group where the NetApp Snapshot exists.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the NetApp Volume where the NetApp Snapshot exists.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'name': name,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
