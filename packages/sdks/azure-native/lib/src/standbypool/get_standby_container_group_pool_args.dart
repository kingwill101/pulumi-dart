// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_standbypool_get_standby_container_group_pool_args_doc}
/// Arguments for getStandbyContainerGroupPool.
/// {@endtemplate}
/// {@macro pulumi_standbypool_get_standby_container_group_pool_args_doc}
class const GetStandbyContainerGroupPoolArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the standby container group pool
  required final pulumi.Input<String> standbyContainerGroupPoolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'standbyContainerGroupPoolName': standbyContainerGroupPoolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      standbyContainerGroupPoolName: pulumi.decodeInput(
        map['standbyContainerGroupPoolName'],
        pulumi.decodeString,
      ),
    );
  }
}
