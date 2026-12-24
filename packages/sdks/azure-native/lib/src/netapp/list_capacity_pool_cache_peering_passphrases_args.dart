// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_list_capacity_pool_cache_peering_passphrases_args_doc}
/// Arguments for listCapacityPoolCachePeeringPassphrases.
/// {@endtemplate}
/// {@macro pulumi_netapp_list_capacity_pool_cache_peering_passphrases_args_doc}
class const ListCapacityPoolCachePeeringPassphrasesArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// The name of the cache resource.
  required final pulumi.Input<String> cacheName,

  /// The name of the capacity pool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'cacheName': cacheName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
