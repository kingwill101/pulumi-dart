// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_storage_task_assignment_args_doc}
/// Arguments for getStorageTaskAssignment.
/// {@endtemplate}
/// {@macro pulumi_storage_get_storage_task_assignment_args_doc}
class const GetStorageTaskAssignmentArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the storage task assignment within the specified resource group. Storage task assignment names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> storageTaskAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'storageTaskAssignmentName': storageTaskAssignmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageTaskAssignmentName: pulumi.decodeInput(
        map['storageTaskAssignmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
