// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_ipam_pool_associated_resources_args_doc}
/// Arguments for listIpamPoolAssociatedResources.
/// {@endtemplate}
/// {@macro pulumi_network_list_ipam_pool_associated_resources_args_doc}
class const ListIpamPoolAssociatedResourcesArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// Pool resource name.
  required final pulumi.Input<String> poolName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
