// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dedicated_cloud_node_properties_response.dart';
import 'sku_response.dart';

/// Result data returned by getDedicatedCloudNode.
class const GetDedicatedCloudNodeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/dedicatedCloudNodes/{dedicatedCloudNodeName}
  final String? id,

  /// Azure region
  final String? location,

  /// {dedicatedCloudNodeName}
  final String? name,

  /// Dedicated Cloud Nodes properties
  final DedicatedCloudNodePropertiesResponse? properties,

  /// Dedicated Cloud Nodes SKU
  final SkuResponse? sku,

  /// Dedicated Cloud Nodes tags
  final Map<String, String>? tags,

  /// {resourceProviderNamespace}/{resourceType}
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        DedicatedCloudNodePropertiesResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
