// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_virtual_hard_disk_args_doc}
/// Arguments for getVirtualHardDisk.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_virtual_hard_disk_args_doc}
class const GetVirtualHardDiskArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the virtual hard disk
  required final pulumi.Input<String> virtualHardDiskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualHardDiskName': virtualHardDiskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualHardDiskName: pulumi.decodeInput(
        map['virtualHardDiskName'],
        pulumi.decodeString,
      ),
    );
  }
}
