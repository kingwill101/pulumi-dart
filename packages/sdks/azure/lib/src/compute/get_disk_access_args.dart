// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_disk_access_get_disk_access_args_doc}
/// Arguments for getDiskAccess.
/// {@endtemplate}
/// {@macro pulumi_compute_get_disk_access_get_disk_access_args_doc}
class const GetDiskAccessArgs({
  /// The name of this Disk Access.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Disk Access exists.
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
