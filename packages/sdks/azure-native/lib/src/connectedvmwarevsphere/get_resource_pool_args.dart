// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedvmwarevsphere_get_resource_pool_args_doc}
/// Arguments for getResourcePool.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_get_resource_pool_args_doc}
class const GetResourcePoolArgs({
  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the resourcePool.
  required final pulumi.Input<String> resourcePoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourcePoolName': resourcePoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourcePoolName: pulumi.decodeInput(
        map['resourcePoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
