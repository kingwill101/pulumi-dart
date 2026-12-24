// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCluster.
class const GetClusterResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The UTC time when the Event Hubs Cluster was created.
  final String? createdAt,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Resource location.
  final String? location,

  /// The metric ID of the cluster resource. Provided by the service and not modifiable by the user.
  final String? metricId,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the Cluster.
  final String? provisioningState,

  /// Properties of the cluster SKU.
  final ClusterSkuResponse? sku,

  /// Status of the Cluster resource
  final String? status,

  /// A value that indicates whether Scaling is Supported.
  final bool? supportsScaling,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The UTC time when the Event Hubs Cluster was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'id': ?id,
      'location': ?location,
      'metricId': ?metricId,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'status': ?status,
      'supportsScaling': ?supportsScaling,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metricId: pulumi.decodeOptional(map['metricId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], ClusterSkuResponse.fromMap),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      supportsScaling: pulumi.decodeOptional(
        map['supportsScaling'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
