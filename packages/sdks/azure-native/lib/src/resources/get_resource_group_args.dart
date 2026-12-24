// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_resource_group_args_doc}
/// Arguments for getResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_get_resource_group_args_doc}
class const GetResourceGroupArgs({
  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceGroupName': resourceGroupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
