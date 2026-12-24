// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_managed_disk_get_managed_disk_args_doc}
/// Arguments for getManagedDisk.
/// {@endtemplate}
/// {@macro pulumi_compute_get_managed_disk_get_managed_disk_args_doc}
class const GetManagedDiskArgs({
  /// Specifies the name of the Managed Disk.
  required final pulumi.Input<String> name,

  /// Specifies the name of the Resource Group where this Managed Disk exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
