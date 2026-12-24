// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_access_control_list_args_doc}
/// Arguments for getAccessControlList.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_access_control_list_args_doc}
class const GetAccessControlListArgs({
  /// Name of the Access Control List.
  required final pulumi.Input<String> accessControlListName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlListName': accessControlListName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlListName: pulumi.decodeInput(
        map['accessControlListName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
