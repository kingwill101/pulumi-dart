// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_stack_get_hci_storage_path_get_hci_storage_path_args_doc}
/// Arguments for getHciStoragePath.
/// {@endtemplate}
/// {@macro pulumi_stack_get_hci_storage_path_get_hci_storage_path_args_doc}
class const GetHciStoragePathArgs({
  /// The name of this Stack HCI Storage Path.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Stack HCI Storage Path exists.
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
