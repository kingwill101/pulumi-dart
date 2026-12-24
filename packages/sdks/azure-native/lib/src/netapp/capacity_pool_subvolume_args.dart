// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_capacity_pool_subvolume_args_doc}
/// The set of arguments for CapacityPoolSubvolume.
/// {@endtemplate}
/// {@macro pulumi_netapp_capacity_pool_subvolume_args_doc}
class const CapacityPoolSubvolumeArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// parent path to the subvolume
  final pulumi.Input<String?>? parentPath,

  /// Path to the subvolume
  final pulumi.Input<String?>? path,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Truncate subvolume to the provided size in bytes
  final pulumi.Input<double?>? size,

  /// The name of the subvolume.
  final pulumi.Input<String?>? subvolumeName,

  /// The name of the volume
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'parentPath': ?parentPath,
      'path': ?path,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
      'size': ?size,
      'subvolumeName': ?subvolumeName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      parentPath: pulumi.decodeOptionalInput(
        map['parentPath'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      subvolumeName: pulumi.decodeOptionalInput(
        map['subvolumeName'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
