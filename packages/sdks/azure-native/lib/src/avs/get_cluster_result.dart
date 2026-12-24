// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The identity
  final int? clusterId,

  /// The cluster size
  final int? clusterSize,

  /// The hosts
  final List<String>? hosts,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The state of the cluster provisioning
  final String? provisioningState,

  /// The SKU (Stock Keeping Unit) assigned to this resource.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Name of the vsan datastore associated with the cluster
  final String? vsanDatastoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clusterId': ?clusterId,
      'clusterSize': ?clusterSize,
      'hosts': ?hosts,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'vsanDatastoreName': ?vsanDatastoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeInt),
      clusterSize: pulumi.decodeOptional(map['clusterSize'], pulumi.decodeInt),
      hosts: pulumi.decodeOptional(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vsanDatastoreName: pulumi.decodeOptional(
        map['vsanDatastoreName'],
        pulumi.decodeString,
      ),
    );
  }
}
