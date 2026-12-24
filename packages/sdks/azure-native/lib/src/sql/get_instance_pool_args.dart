// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_instance_pool_args_doc}
/// Arguments for getInstancePool.
/// {@endtemplate}
/// {@macro pulumi_sql_get_instance_pool_args_doc}
class const GetInstancePoolArgs({
  /// The name of the instance pool to be retrieved.
  required final pulumi.Input<String> instancePoolName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePoolName': instancePoolName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePoolName: pulumi.decodeInput(
        map['instancePoolName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
