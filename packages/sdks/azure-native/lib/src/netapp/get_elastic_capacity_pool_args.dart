// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_get_elastic_capacity_pool_args_doc}
/// Arguments for getElasticCapacityPool.
/// {@endtemplate}
/// {@macro pulumi_netapp_get_elastic_capacity_pool_args_doc}
class const GetElasticCapacityPoolArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The name of the ElasticCapacityPool
  required final pulumi.Input<String> poolName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'poolName': poolName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
