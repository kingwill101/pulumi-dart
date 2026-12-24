// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_managed_dev_ops_pool_get_managed_dev_ops_pool_args_doc}
/// Arguments for getManagedDevOpsPool.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_managed_dev_ops_pool_get_managed_dev_ops_pool_args_doc}
class const GetManagedDevOpsPoolArgs({
  /// The name of this Managed DevOps Pool.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Managed DevOps Pool exists.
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
