// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagemover_get_storage_mover_args_doc}
/// Arguments for getStorageMover.
/// {@endtemplate}
/// {@macro pulumi_storagemover_get_storage_mover_args_doc}
class const GetStorageMoverArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Storage Mover resource.
  required final pulumi.Input<String> storageMoverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageMoverName': storageMoverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageMoverName: pulumi.decodeInput(
        map['storageMoverName'],
        pulumi.decodeString,
      ),
    );
  }
}
