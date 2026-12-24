// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connectedcache_get_isp_cache_nodes_operation_bgp_cidrs_args_doc}
/// Arguments for getIspCacheNodesOperationBgpCidrs.
/// {@endtemplate}
/// {@macro pulumi_connectedcache_get_isp_cache_nodes_operation_bgp_cidrs_args_doc}
class const GetIspCacheNodesOperationBgpCidrsArgs({
  /// Name of the ConnectedCache resource
  required final pulumi.Input<String> cacheNodeResourceName,

  /// Name of the Customer resource
  required final pulumi.Input<String> customerResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeResourceName': cacheNodeResourceName,
      'customerResourceName': customerResourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeResourceName: pulumi.decodeInput(
        map['cacheNodeResourceName'],
        pulumi.decodeString,
      ),
      customerResourceName: pulumi.decodeInput(
        map['customerResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
