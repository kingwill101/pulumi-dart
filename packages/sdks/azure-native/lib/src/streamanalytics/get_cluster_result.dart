// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_sku_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Represents the number of streaming units currently being used on the cluster.
  final int? capacityAllocated,

  /// Represents the sum of the SUs of all streaming jobs associated with the cluster. If all of the jobs were running, this would be the capacity allocated.
  final int? capacityAssigned,

  /// Unique identifier for the cluster.
  final String? clusterId,

  /// The date this cluster was created.
  final String? createdDate,

  /// The current entity tag for the cluster. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  final String? etag,

  /// Fully qualified resource Id for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The status of the cluster provisioning. The three terminal states are: Succeeded, Failed and Canceled
  final String? provisioningState,

  /// The SKU of the cluster. This determines the size/capacity of the cluster. Required on PUT (CreateOrUpdate) requests.
  final ClusterSkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. Ex- Microsoft.Compute/virtualMachines or Microsoft.Storage/storageAccounts.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'capacityAllocated': ?capacityAllocated,
      'capacityAssigned': ?capacityAssigned,
      'clusterId': ?clusterId,
      'createdDate': ?createdDate,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      capacityAllocated: pulumi.decodeOptional(
        map['capacityAllocated'],
        pulumi.decodeInt,
      ),
      capacityAssigned: pulumi.decodeOptional(
        map['capacityAssigned'],
        pulumi.decodeInt,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], ClusterSkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
