// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagepool_get_iscsi_target_args_doc}
/// Arguments for getIscsiTarget.
/// {@endtemplate}
/// {@macro pulumi_storagepool_get_iscsi_target_args_doc}
class const GetIscsiTargetArgs({
  /// The name of the Disk Pool.
  required final pulumi.Input<String> diskPoolName,

  /// The name of the iSCSI Target.
  required final pulumi.Input<String> iscsiTargetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskPoolName': diskPoolName,
      'iscsiTargetName': iscsiTargetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskPoolName: pulumi.decodeInput(
        map['diskPoolName'],
        pulumi.decodeString,
      ),
      iscsiTargetName: pulumi.decodeInput(
        map['iscsiTargetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
