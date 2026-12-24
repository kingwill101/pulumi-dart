// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storageactions_get_storage_task_args_doc}
/// Arguments for getStorageTask.
/// {@endtemplate}
/// {@macro pulumi_storageactions_get_storage_task_args_doc}
class const GetStorageTaskArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the storage task within the specified resource group. Storage task names must be between 3 and 18 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> storageTaskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageTaskName': storageTaskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageTaskName: pulumi.decodeInput(
        map['storageTaskName'],
        pulumi.decodeString,
      ),
    );
  }
}
