// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_snapshot_snapshot_args_doc}
/// The set of arguments for Snapshot.
/// {@endtemplate}
/// {@macro pulumi_netapp_snapshot_snapshot_args_doc}
class const SnapshotArgs({
  /// The name of the NetApp account in which the NetApp Pool should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accountName,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the NetApp Snapshot. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the NetApp pool in which the NetApp Volume should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> poolName,

  /// The name of the resource group where the NetApp Snapshot should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the NetApp volume in which the NetApp Snapshot should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'location': ?location,
      'name': ?name,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
